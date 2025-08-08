import SwiftUI

public enum AppFont: String, CaseIterable {
    case robotoBold = "RobotoCondensed-Bold"

    /// Register all fonts for the app.
    /// - Note: This method should be called in the `init()` of the main app.
    public static func register() {
        for font in AppFont.allCases {
            registerFont(named: font.rawValue, withExtension: "ttf", from: .module)
        }
    }

    private static func registerFont(named fontName: String, withExtension ext: String, from bundle: Bundle) {
        guard let fontURL = bundle.url(forResource: fontName, withExtension: ext) else {
            fatalError("Couldn't find font file: \(fontName).\(ext)")
        }

        var error: Unmanaged<CFError>?

        let success = CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, &error)

        if !success {
            let description = (error?.takeUnretainedValue().localizedDescription ?? "unknown error")
            print("⚠️ Failed to register font \(fontName): \(description)")
        } else {
            print("✅ Successfully registered font: \(fontName)")
        }

#if DEBUG
        printSystemFonts()
#endif
    }

    /// Prints all registered fonts for debugging.
    private static func printSystemFonts() {
        let identifier = "[SYSTEM FONTS]"

        for family in UIFont.familyNames.sorted() {
            debugPrint("\(identifier) FONT FAMILY :  \(family)")
            for name in UIFont.fontNames(forFamilyName: family) {
                debugPrint("\(identifier) FONT NAME :  \(name)")
            }
        }
    }
}
