import Assets
import SwiftUI

public extension Font {
    static var robotoBody: Font {
        roboto(.body)
    }

    static var robotoTitle2: Font {
        roboto(.title2)
    }

    static func roboto(_ style: Font.TextStyle) -> Font {
        appFont(.robotoBold, relativeTo: style)
    }

    private static func appFont(_ font: AppFont, relativeTo style: Font.TextStyle) -> Font {
        custom(font.rawValue, size: style.size, relativeTo: style)
    }
}

extension Font.TextStyle {
    var size: CGFloat {
        switch self {
        case .largeTitle: return 36
        case .title: return 32
        case .title2: return 24
        case .title3: return 20
        case .headline, .body: return 16
        case .subheadline, .callout: return 14
        case .footnote: return 12
        case .caption: return 11
        case .caption2: return 10
        @unknown default: return 16
        }
    }
}
