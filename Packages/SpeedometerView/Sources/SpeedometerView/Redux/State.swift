import Foundation

struct SpeedometerState: Sendable {
    let  ticks: [(value: Double, label: String)] = Constants.ticks

    var userInput: String = ""
    var currentSpeed: Double = 0
    var targetSpeed: Double = 0
    var isAnimating: Bool = false
    var isInputTextFieldActive: Bool = true
    var isSubmitButtonActive: Bool = true

    var normalizedProgress: Double {
        let clampedSpeed = min(currentSpeed, Constants.maxSpeed)
        return clampedSpeed / Constants.maxSpeed
    }

    var trimEnd: CGFloat {
        CGFloat(normalizedProgress * (Constants.maxAngle / 360))
    }

    var needleAngle: Double {
        (currentSpeed / Constants.maxSpeed) * Constants.maxAngle - Constants.maxAngle / 2 + 90
    }

    var displayValue: String {
        let maxValue: Double = 1000
        var normalizedValue = getNormalizedValue(for: currentSpeed)

        if normalizedValue >= maxValue {
            if let userInput = Double(userInput), userInput > Constants.maxSpeed {
                normalizedValue = userInput
            }
            return String(format: "%.1fk", normalizedValue / maxValue)
        } else {
            return String(format: "%.0f", normalizedValue)
        }
    }
}

private extension SpeedometerState {
    func getNormalizedValue(for speed: Double) -> Double {
        let normalizedProgress = min(speed, Constants.maxSpeed) / Constants.maxSpeed

        let progress = normalizedProgress * Double(Constants.scaleValues.count - 1)
        let index = Int(progress)
        let fraction = progress - Double(index)

        if index >= Constants.scaleValues.count - 1 {
            return Double(Constants.scaleValues.last ?? Int(Constants.maxSpeed))
        }

        let currentScale = Double(Constants.scaleValues[index])
        let nextScale = Double(Constants.scaleValues[index + 1])

        return currentScale + (nextScale - currentScale) * fraction
    }
}
