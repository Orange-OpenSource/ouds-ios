//
// Software Name: OUDS iOS
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Authors: See CONTRIBUTORS.txt
// Software description: A SwiftUI components library with code examples for Orange Unified Design System
//

#if !os(watchOS)
import CoreGraphics

// MARK: - Tab Item Measurement

/// Natural header width, excluding the description, and preferred theme spacing.
struct TabItemMeasurement: Equatable {
    let contentWidth: CGFloat
    let leadingPadding: CGFloat
    let trailingPadding: CGFloat

    var padding: CGFloat { leadingPadding + trailingPadding }
    var preferredWidth: CGFloat { contentWidth + padding }
}

// MARK: - Tab Item Allocation

struct TabItemAllocation: Equatable {
    let width: CGFloat
    let leadingPadding: CGFloat
    let trailingPadding: CGFloat
}

// MARK: - Tab Width Allocation

/// Keeps equal columns when they fit, then reduces padding to fit the natural header widths.
enum TabWidthAllocation {

    enum Result {
        case fits([TabItemAllocation])
        case needsScrolling
    }

    static func calculate(width: CGFloat, spacing: CGFloat, items: [TabItemMeasurement]) -> Result {
        guard !items.isEmpty else { return .fits([]) }

        // Reserve room for the gaps between tabs.
        let count = CGFloat(items.count)
        let available = max(0, width - max(0, spacing) * (count - 1))
        let equalWidth = available / count

        // Use equal columns when every tab fits with its preferred padding.
        if items.allSatisfy({ $0.preferredWidth <= equalWidth }) {
            return .fits(items.map {
                TabItemAllocation(width: equalWidth, leadingPadding: $0.leadingPadding, trailingPadding: $0.trailingPadding)
            })
        }

        let contentWidth = items.reduce(0) { $0 + $1.contentWidth }
        guard contentWidth <= available else { return .needsScrolling }

        // Preserve the header widths, reduce padding as needed, and share any leftover space evenly.
        let padding = items.reduce(0) { $0 + $1.padding }
        let scale = paddingScale(padding, available: available - contentWidth)
        let extraWidth = max(0, available - contentWidth - padding * scale) / count
        return .fits(items.map {
            TabItemAllocation(
                width: $0.contentWidth + $0.padding * scale + extraWidth,
                leadingPadding: $0.leadingPadding * scale,
                trailingPadding: $0.trailingPadding * scale)
        })
    }

    /// Gives each scrolling tab its preferred width. A capped tab may reduce padding or wrap.
    static func scrolling(items: [TabItemMeasurement], minimumWidth: CGFloat, maximumWidth: CGFloat?) -> [TabItemAllocation] {
        items.map { item in
            let preferredWidth = max(minimumWidth, item.preferredWidth)
            let width = min(preferredWidth, maximumWidth ?? preferredWidth)
            let scale = item.preferredWidth <= width ? 1 : paddingScale(item.padding, available: width - item.contentWidth)
            return TabItemAllocation(width: width, leadingPadding: item.leadingPadding * scale, trailingPadding: item.trailingPadding * scale)
        }
    }

    private static func paddingScale(_ padding: CGFloat, available: CGFloat) -> CGFloat {
        padding > 0 ? min(1, max(0, available / padding)) : 0
    }
}
#endif
