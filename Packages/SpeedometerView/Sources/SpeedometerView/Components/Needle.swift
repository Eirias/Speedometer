import SwiftUI

struct Needle: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            let lineWidth: CGFloat = 5
            let cornerRadius: CGFloat = 2

            let needleRect = CGRect(
                x: 0,
                y: rect.midY - lineWidth/2,
                width: rect.width,
                height: lineWidth
            )

            path.addRoundedRect(in: needleRect, cornerSize: CGSize(width: cornerRadius, height: cornerRadius))
        }
    }
}
