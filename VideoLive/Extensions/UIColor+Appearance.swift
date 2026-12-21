//
//  UIColor+Appearance.swift
//  VideoLive
//

import UIKit
import SendbirdUIKit

/// Colors that adapt to the light and dark appearance.
///
/// Each color is defined in `Assets.xcassets/Colors` with a light ("Any") and a dark variant,
/// so storyboards can use it by name and UIKit switches it automatically when the appearance changes.
/// The values follow the Sendbird UIKit palette (`SBUColorSet`).
extension UIColor {
    /// Screen background.
    static let appBackground = asset("Background")
    /// Background of surfaces placed above the screen, such as navigation bars, tab bars and text fields.
    static let appElevatedBackground = asset("ElevatedBackground")
    /// High-emphasis text such as titles and values.
    static let appTextPrimary = asset("TextPrimary")
    /// Mid-emphasis text such as captions and field names.
    static let appTextSecondary = asset("TextSecondary")
    /// Low-emphasis text such as placeholders.
    static let appTextTertiary = asset("TextTertiary")
    /// Divider lines.
    static let appSeparator = asset("Separator")
    /// Background of a user or cover image that has no image yet.
    static let appPlaceholderBackground = asset("PlaceholderBackground")
    /// Icon drawn on top of `appPlaceholderBackground`.
    static let appPlaceholderIcon = asset("PlaceholderIcon")
    /// Brand color for buttons and highlights. It is lighter in dark appearance to keep enough contrast.
    static let appAccent = asset("AccentColor")

    /// Creates a color that resolves to `light` or `dark` depending on the current appearance.
    convenience init(light: UIColor, dark: UIColor) {
        self.init { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? dark : light
        }
    }

    /// Returns the fixed color this color takes in `colorScheme`, so that it no longer changes with the appearance.
    func resolved(for colorScheme: SBUThemeColorScheme) -> UIColor {
        resolvedColor(with: UITraitCollection(userInterfaceStyle: colorScheme == .dark ? .dark : .light))
    }

    private static func asset(_ name: String) -> UIColor {
        guard let color = UIColor(named: name) else {
            fatalError("Color asset '\(name)' is missing from Assets.xcassets")
        }
        return color
    }
}

extension SBUTheme {
    /// Makes Sendbird UIKit use the color scheme that matches the appearance of `traitCollection`.
    ///
    /// Sendbird UIKit components such as `SBUActionSheet`, `SBUAlertView` and `SBUEmptyView` take their colors
    /// from `SBUTheme`, which doesn't follow the system appearance by itself.
    static func syncColorScheme(with traitCollection: UITraitCollection) {
        let colorScheme: SBUThemeColorScheme = traitCollection.userInterfaceStyle == .dark ? .dark : .light
        guard SBUTheme.colorScheme != colorScheme else { return }
        SBUTheme.set(colorScheme: colorScheme)
    }
}

extension SBUComponentTheme {
    /// A theme for `SBUActionSheet` that keeps the sheet opaque.
    ///
    /// From iOS 26, Sendbird UIKit applies the Liquid Glass style and makes the component background clear,
    /// but `SBUActionSheet` doesn't draw a glass effect behind its items, so the screen behind the sheet shows through.
    /// This theme gives the items the same opaque background as the style without Liquid Glass.
    static func opaqueActionSheet(colorScheme: SBUThemeColorScheme) -> SBUComponentTheme {
        let isDark = colorScheme == .dark
        let theme: SBUComponentTheme = isDark ? .dark : .light
        theme.$backgroundColorAdaptive.updateValues(
            liquidGlass: isDark ? SBUColorSet.background500 : SBUColorSet.background50
        )
        return theme
    }
}

extension SBUActionSheet {
    /// Shows an action sheet in the current color scheme, with the opaque background of `opaqueActionSheet(colorScheme:)`.
    ///
    /// The sheet draws its background once, when it's shown, so it keeps that color scheme even if the appearance
    /// changes while it's open. The item colors are fixed to the same color scheme here so that they keep matching
    /// the background. Otherwise an app color, which follows the appearance, could end up white on a white sheet.
    static func showOpaque(
        items: [SBUActionSheetItem],
        cancelItem: SBUActionSheetItem,
        delegate: SBUActionSheetDelegate? = nil
    ) {
        let colorScheme = SBUTheme.colorScheme
        for item in items + [cancelItem] {
            item.color = item.color?.resolved(for: colorScheme)
        }
        show(
            items: items,
            cancelItem: cancelItem,
            oneTimetheme: .opaqueActionSheet(colorScheme: colorScheme),
            delegate: delegate
        )
    }
}
