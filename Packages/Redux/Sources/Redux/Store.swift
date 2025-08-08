import Observation
import SwiftUI

/// Type that stores the state of the app or feature.
@Observable @dynamicMemberLookup @MainActor public final class Store<State: Sendable, Action: Sendable>: Sendable {
	private var state: State
	private let reducer: any Reducer<State, Action>
	private let middlewares: any Collection<any Middleware<State, Action>>

	/// Creates an instance of `Store` with the folowing parameters.
	public init(
		initialState state: State,
		reducer: some Reducer<State, Action>,
		middlewares: some Collection<any Middleware<State, Action>>
	) {
		self.state = state
		self.reducer = reducer
		self.middlewares = middlewares
	}

	/// A subscript providing access to the state of the store.
    public subscript<T>(dynamicMember keyPath: KeyPath<State, T> & Sendable) -> T {
		state[keyPath: keyPath]
	}

	/// Use this method to mutate the state of the store by feeding actions.
	public func send(_ action: Action) async {
		apply(action)
		await intercept(action)
	}

	private func apply(_ action: Action) {
		state = reducer.reduce(oldState: state, with: action)
	}

	private func intercept(_ action: Action) async {
		await withTaskGroup(of: Action?.self) { group in
			for middleware in middlewares {
				group.addTask {
					await middleware.process(state: self.state, with: action)
				}
			}

			for await case let nextAction? in group {
				await send(nextAction)
			}
		}
	}
}

public extension Store {
	/// Use this method to create a `SwiftUI.Binding` from any instance of `Store`.
	func binding<Value>(
		extract: @escaping (State) -> Value,
		embed: @escaping (Value) -> Action
	) -> Binding<Value> {
		.init(
			get: { extract(self.state) },
			set: { newValue in
				let action = embed(newValue)

				self.apply(action)

				Task {
					await self.intercept(action)
				}
			}
		)
	}

	func bindingGetOnly<Value>(extract: @escaping (State) -> Value) -> Binding<Value> {
		.init(
			get: { extract(self.state) },
			set: { _ in }
		)
	}

	func bindingGetOnly<Value>(extract: @escaping (State) -> Value?) -> Binding<Value?> {
		.init(
			get: { extract(self.state) },
			set: { _ in }
		)
	}
}
