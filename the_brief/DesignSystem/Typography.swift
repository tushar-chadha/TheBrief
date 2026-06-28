import SwiftUI

// PostScript names — these are NOT filenames
// They are the internal font identifier
// Wrong name = silent fallback to system font
// Verify these match what printed in your console
private enum FontName {
    // Source Serif 4 — editorial content
    static let serifRegular  = "SourceSerif4-Regular"
    static let serifSemiBold = "SourceSerif4-SemiBold"
    static let serifBold     = "SourceSerif4-Bold"
    static let serifItalic   = "SourceSerif4-Italic"
    
    // Inter — UI elements
    static let sansRegular   = "Inter-Regular"
    static let sansMedium    = "Inter-Medium"
    static let sansBold      = "Inter-Bold"
}

extension Font {
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: Editorial — Source Serif 4
    // Everything the user reads
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    // Hero article headlines
    // relativeTo: .largeTitle means this scales
    // when user increases text size in Accessibility
    static let displayLarge = Font.custom(
        FontName.serifBold,
        size: 34,
        relativeTo: .largeTitle
    )
    
    // Article card headlines in feed
    static let headlineMedium = Font.custom(
        FontName.serifSemiBold,
        size: 22,
        relativeTo: .headline
    )
    
    // Smaller card headlines
    static let headlineSmall = Font.custom(
        FontName.serifSemiBold,
        size: 18,
        relativeTo: .subheadline
    )
    
    // Full article body text
    // 18px matches design spec
    static let bodyReading = Font.custom(
        FontName.serifRegular,
        size: 18,
        relativeTo: .body
    )
    
    // Article standfirst / summary line
    static let standfirst = Font.custom(
        FontName.serifItalic,
        size: 16,
        relativeTo: .callout
    )
    
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    // MARK: UI — Inter
    // Everything the user interacts with
    // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    
    // Section labels: "WORLD", "TECHNOLOGY"
    // These will also get .tracking and .uppercase
    static let labelCaps = Font.custom(
        FontName.sansBold,
        size: 11,
        relativeTo: .caption
    )
    
    // Buttons, tab labels, navigation items
    static let uiMedium = Font.custom(
        FontName.sansMedium,
        size: 14,
        relativeTo: .callout
    )
    
    // Author names, timestamps, read time
    static let metadata = Font.custom(
        FontName.sansRegular,
        size: 12,
        relativeTo: .caption
    )
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
// MARK: View Modifier for section headers
// Combines font + tracking + uppercase
// into one reusable modifier
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
extension View {
    func sectionLabelStyle() -> some View {
        self
            .font(.labelCaps)
            .tracking(1.2)  // letter spacing
            .textCase(.uppercase)
            .foregroundStyle(Color.adaptiveTextSecondary)
    }
}
