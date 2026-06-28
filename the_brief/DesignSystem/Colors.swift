import SwiftUI

extension Color {
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: Brand Colors
    // Use sparingly — only for primary
    // actions and key brand moments
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    // The Economist red
    // Used for: active tab, progress bars,
    // bookmark icon, primary buttons
    static let economistRed = Color(hex: "#E8192C")
    
    // Deep navy blue
    // Used for: links, secondary actions
    static let economistNavy = Color(hex: "#003560")
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: Adaptive Colors
    // These automatically switch between
    // light and dark mode — ALWAYS use
    // these for backgrounds and text
    // Never use Color.black or Color.white
    // directly — they break in dark mode
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    // Main app background
    // Light: warm off-white  Dark: deep ink
    static let adaptiveBackground = Color(
        UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#121212")  // deep ink
                : UIColor(hex: "#FFF8F7")  // warm paper
        }
    )
    
    // Card and surface background
    // Light: pure white  Dark: slightly elevated
    static let adaptiveSurface = Color(
        UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#1E1E1E")
                : UIColor(hex: "#FFFFFF")
        }
    )
    
    // Primary text
    // Light: near-black  Dark: soft white
    // NOT pure white in dark — reduces eye strain
    static let adaptiveText = Color(
        UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#E0E0E0")
                : UIColor(hex: "#291715")
        }
    )
    
    // Secondary text — timestamps, metadata
    static let adaptiveTextSecondary = Color(
        UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#9E9E9E")
                : UIColor(hex: "#5D3F3D")
        }
    )
    
    // Divider lines between articles
    static let adaptiveDivider = Color(
        UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(hex: "#2D2D2D")
                : UIColor(hex: "#E7BCB9")
        }
    )
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: Hex Initialiser
    // Converts "#E8192C" → SwiftUI Color
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    init(hex: String) {
        let hex = hex.trimmingCharacters(
            in: CharacterSet.alphanumerics.inverted
        )
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

// UIColor version — needed for dynamic provider
// UIColor { trait in } is how iOS switches
// colors based on light/dark mode at runtime
extension UIColor {
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(
            in: CharacterSet.alphanumerics.inverted
        )
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = CGFloat((int >> 16) & 0xFF) / 255
        let g = CGFloat((int >> 8) & 0xFF) / 255
        let b = CGFloat(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b, alpha: 1)
    }
}
