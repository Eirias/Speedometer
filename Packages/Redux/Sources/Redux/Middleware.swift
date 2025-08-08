/// Protocol defining a way to intercept an action to return another one.
public protocol Middleware<State, Action>: Sendable {
	associatedtype State: Sendable
	associatedtype Action: Sendable

	/// The method processing the current action and returning another one.
    func process(state: State, with action: Action) async -> Action?
}
