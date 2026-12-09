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

import OUDSFoundations
import OUDSTokensSemantic
import SwiftUI

/// Applies the same presentation and accessibility to the closure and intent buttons.
struct ButtonPresentation: ViewModifier {

    // MARK: - Properties

    let appearance: OUDSButton.Appearance
    let style: OUDSButton.Style
    let size: OUDSButton.Size
    let isFullWidth: Bool
    let accessibilityLabel: Text

    @State private var isHover = false

    @Environment(\.oudsColoredSurfaceMode) private var onColoredSurface

    // MARK: - View Modifier

    func body(content: Content) -> some View {
        if onColoredSurface != nil, appearance == .negative || appearance == .brand {
            OL.fatal("An OUDS button with a negative or brand appearance is not allowed on an OUDSColoredSurface.")
        }

        return content
            .buttonStyle(StyleForButton(appearance: appearance, style: style, size: size, isHover: isHover, isFullWidth: isFullWidth))
            .disabled(style != .default)
            .accessibilityLabel(resolvedAccessibilityLabel)
        #if !os(watchOS) && !os(tvOS)
            .onHover { isHover in
                self.isHover = isHover
            }
        #endif
    }

    private var resolvedAccessibilityLabel: Text {
        guard case let .loading(progress) = style else {
            return accessibilityLabel
        }

        let loadingLabel = "core_common_loading_a11y".localized()
        guard let progress else {
            return Text(verbatim: loadingLabel)
        }

        let clamped = min(max(progress, 0.0), 1.0)
        let percent = Int((clamped * 100).rounded())
        let percentValue = "core_progressIndicator_percent_value".localized(with: percent)
        return Text(verbatim: "\(loadingLabel), \(percentValue)")
    }
}
