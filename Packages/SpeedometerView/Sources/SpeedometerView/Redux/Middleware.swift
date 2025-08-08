import Redux
import Foundation

actor SpeedometerMiddleware: Middleware {
    typealias State = SpeedometerState

	func process(state: State, with action: Action) async -> Action? {
        do {
            switch action {
            case .startAnimation:
                return .updateAnimationProgress(progress: 0.0)

            case let .updateAnimationProgress(progress):
                guard progress < 1.0 else {
                    return .animationComplete
                }

                let nextProgress = min(progress + Constants.progressStep, 1.0)
                try await Task.sleep(nanoseconds: UInt64(Constants.frameDuration))
                return .updateAnimationProgress(progress: nextProgress)

            default:
                break
            }
        } catch {
            // Add error handling, if there is more than one possible error
            print("Couldn't sleep task with error: \(error)")
        }

        return nil
	}
}
