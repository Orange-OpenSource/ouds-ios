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
import OUDSThemesContract
import SwiftUI

// MARK: - Tabs Divider

/// The contained divider continues across grid margins and gaps, leaving an opening
/// only for the visible part of the selected tab.
struct TabsDivider: ViewModifier {

    let appearance: TabsAppearance
    let isVisible: Bool

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    @ViewBuilder
    func body(content: Content) -> some View {
        if isVisible, appearance == .line {
            content.background(alignment: .bottom) {
                OUDSHorizontalDivider()
                    .accessibilityHidden(true)
            }
        } else if isVisible, theme.containedTabs.divider {
            content.backgroundPreferenceValue(TabsDividerBounds.self) { bounds in
                GeometryReader { geometry in
                    let row = CGRect(origin: .zero, size: geometry.size)
                    let viewport = bounds[.viewport].map { geometry[$0] } ?? row
                    let selection = bounds[.selection].map { geometry[$0].intersection(viewport).intersection(row) } ?? .null
                    let color = isEnabled ? theme.containedTabs.colorBorderDividerEnabled : theme.containedTabs.colorBorderDividerDisabled
                    divider(in: row, excluding: selection).fill(color)
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
        } else {
            content
        }
    }

    private func divider(in row: CGRect, excluding selection: CGRect) -> Path {
        let height = theme.containedTabs.borderWidthDivider
        let y = row.maxY - height
        return Path { path in
            if selection.isNull {
                path.addRect(CGRect(x: 0, y: y, width: row.width, height: height))
            } else {
                path.addRect(CGRect(x: 0, y: y, width: selection.minX, height: height))
                path.addRect(CGRect(x: selection.maxX, y: y, width: row.width - selection.maxX, height: height))
            }
        }
    }
}

// MARK: - Tabs Divider Bounds

struct TabsDividerBounds: PreferenceKey {
    enum Element {
        case selection, viewport
    }

    static var defaultValue: [Element: Anchor<CGRect>] { [:] }

    static func reduce(value: inout [Element: Anchor<CGRect>], nextValue: () -> [Element: Anchor<CGRect>]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
    }
}
#endif
