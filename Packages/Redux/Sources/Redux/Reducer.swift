/// Protocol defining the way to mutate the state by applying an action.
public protocol Reducer<State, Action> {
	associatedtype State
	associatedtype Action

	/// The function returning a new state by taking an old state and an action.
	func reduce(oldState: State, with action: Action) -> State
}
