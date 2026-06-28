import CoreGraphics

// 4pt grid — every value is a multiple of 4
// This creates mathematical harmony across the UI
// When every spacing follows the same unit,
// the layout feels consistent without trying
enum Spacing {
    static let xs:  CGFloat = 4   // icon internal padding
    static let sm:  CGFloat = 8   // tight gaps
    static let md:  CGFloat = 16  // standard padding
    static let lg:  CGFloat = 24  // card padding
    static let xl:  CGFloat = 32  // section gaps
    static let xxl: CGFloat = 48  // major section breaks
    
    // Layout specific
    static let screenMargin: CGFloat = 24  // edge of screen
    static let cardPadding:  CGFloat = 24  // inside cards
    static let gutter:       CGFloat = 16  // between columns
}

// Corner radii — from design doc
enum Radius {
    static let sm:   CGFloat = 4    // small tags
    static let md:   CGFloat = 8    // buttons, inputs
    static let img:  CGFloat = 12   // image containers
    static let lg:   CGFloat = 16   // large cards
    static let pill: CGFloat = 999  // section pills
}
