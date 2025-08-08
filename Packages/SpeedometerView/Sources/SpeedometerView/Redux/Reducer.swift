import Redux

struct SpeedometerReducer: Reducer {
    typealias State = SpeedometerState

	func reduce(oldState: State, with action: Action) -> State {
		var state = oldState
        switch action {
        case let .updateTextField(userInput):
            state.userInput = userInput

        case .startAnimation:
            guard let inputSpeed = Double(state.userInput) else { break }
            let targetSpeed = convertInputToSpeedValue(inputSpeed)
            state.targetSpeed = targetSpeed
            state.isAnimating = true
            state.isInputTextFieldActive = false
            state.isSubmitButtonActive = false

        case let .updateAnimationProgress(progress):
            let startSpeed = 0.0
            let endSpeed = state.targetSpeed
            state.currentSpeed = startSpeed + (endSpeed - startSpeed) * progress

        case .animationComplete:
            state.isAnimating = false

        case .reset:
            state.userInput = ""
            state.currentSpeed = 0
            state.targetSpeed = 0
            state.isAnimating = false
            state.isInputTextFieldActive = true
            state.isSubmitButtonActive = true
        }
		return state
	}
    
    private func convertInputToSpeedValue(_ input: Double) -> Double {
        let scaleValues = Constants.scaleValues

        for i in 0..<scaleValues.count - 1 {
            let currentScale = Double(scaleValues[i])
            let nextScale = Double(scaleValues[i + 1])
            
            if input >= currentScale && input <= nextScale {
                let rangeProgress = (input - currentScale) / (nextScale - currentScale)
                let normalizedProgress = (Double(i) + rangeProgress) / Double(scaleValues.count - 1)
                return normalizedProgress * Constants.maxSpeed
            }
        }
        
        return Constants.maxSpeed
    }
}
