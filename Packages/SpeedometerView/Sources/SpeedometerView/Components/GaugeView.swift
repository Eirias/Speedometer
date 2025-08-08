import Assets
import DesignSystem
import SwiftUI

struct GaugeView: View {
    private let ticks: [(value: Double, label: String)]
    private var currentSpeed: Double
    private var displayValue: String
    private var normalizedProgress: Double
    private var trimEnd: CGFloat
    private var needleAngle: Double

    init(
        currentSpeed: Double,
        normalizedProgress: Double,
        trimEnd: CGFloat,
        needleAngle: Double,
        displayValue: String,
        ticks: [(value: Double, label: String)]
    ) {
        self.currentSpeed = currentSpeed
        self.displayValue = displayValue
        self.ticks = ticks
        self.normalizedProgress = normalizedProgress
        self.trimEnd = trimEnd
        self.needleAngle = needleAngle
    }

    var body: some View {
        ZStack {
            Image.frameComponent
                .resizable()
                .scaledToFit()
                .aspectRatio(contentMode: .fit)

            Circle()
                .trim(from: 0, to: trimEnd)
                .stroke(Color.blueBase, style: StrokeStyle(
                    lineWidth: Constants.progressBarThickness,
                    lineCap: .round
                ))
                .rotationEffect(.degrees(Constants.startAngle))
                .animation(.easeOut(duration: Constants.animationDuration), value: normalizedProgress)
                .frame(width: Constants.maxSizeValue - Constants.progressBarThickness, height: Constants.maxSizeValue - Constants.progressBarThickness)

            ScaleLabelsView(
                startAngle: Constants.startAngle,
                coveredRadius: Constants.maxAngle,
                ticks: ticks
            )
            .frame(width: Constants.maxSizeValue, height: Constants.maxSizeValue)

            Text(displayValue)
                .font(Font.robotoTitle2)
                .foregroundStyle(Color.blueBase)
                .offset(y: 80)
        }
        .frame(width: Constants.maxSizeValue, height: Constants.maxSizeValue)
        .overlay(
            Needle()
                .fill(Color.blueBase)
                .frame(width: Constants.needleLength, height: Constants.needleThickness)
                .offset(x: -55, y: 0)
                .rotationEffect(.degrees(needleAngle), anchor: .center)
                .animation(.linear(duration: Constants.animationDuration), value: needleAngle)
        )
    }
}

struct ScaleLabelsView: View {
    private let startAngle: Double
    private let coveredRadius: Double
    private let ticks: [(value: Double, label: String)]

    init(startAngle: Double, coveredRadius: Double, ticks: [(value: Double, label: String)]) {
        self.startAngle = startAngle
        self.coveredRadius = coveredRadius
        self.ticks = ticks
    }

    var body: some View {
        GeometryReader { geometry in
            let size = min(geometry.size.width, geometry.size.height)
            let center = CGPoint(x: size / 2, y: size / 2)
            let radius = size * 0.4
            let end = startAngle + coveredRadius
            let segments = ticks.count - 1
            let step = (end - startAngle) / Double(segments)

            ForEach(0..<ticks.count, id: \.self) { index in
                let angle = startAngle + step * Double(index)
                let radians = angle * .pi / 180
                let x = center.x + cos(radians) * radius
                let y = center.y + sin(radians) * radius

                Text(ticks[index].label)
                    .font(Font.robotoBody)
                    .foregroundStyle(Color.white)
                    .position(x: x, y: y)
            }
        }
    }
}

#Preview {
    GaugeView(
        currentSpeed: 0,
        normalizedProgress: 0,
        trimEnd: 0,
        needleAngle: 100,
        displayValue: "0",
        ticks: Constants.ticks
    )
}
