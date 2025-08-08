import Foundation

enum Action: Sendable {
    case updateTextField(userInput: String)
    case startAnimation
    case updateAnimationProgress(progress: Double)
    case animationComplete
    case reset
}
