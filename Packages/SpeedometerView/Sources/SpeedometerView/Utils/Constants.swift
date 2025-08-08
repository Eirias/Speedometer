import Foundation

enum Constants {
   static let needleLength: CGFloat = 124
   static let needleThickness: CGFloat = 5
   static let progressBarThickness: CGFloat = 9
   static let maxSizeValue: CGFloat = 328

    static let startAngle: Double = -200
    static let maxAngle: Double = 220
    static let maxSpeed: Double = 100_000

    static let scaleLabels = ["0", "1k", "5k", "10k", "25k", "50k", "100k+"]
    static let scaleValues = [0, 1000, 5000, 10000, 25000, 50000, 100000]
    static var ticks: [(value: Double, label: String)] {
        zip(Self.scaleValues, Self.scaleLabels).map { (value, label) in
            (value: Double(value), label: label)
        }
    }

    static let animationDuration: Double = 0.3
    static let frameDuration = 8_333_333
    static let progressStep = 0.033
}
