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

import OUDSThemesContract
import OUDSTokensRaw
import OUDSTokensSemantic
import SwiftUI

struct CardBackgroundModifier: ViewModifier {

    // MARK: Stored properties

    let style: OUDSCardStyle
    let interactionState: OUDSButtonInteractionState
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var currentColorScheme
    @Environment(\.oudsOnColoredSurfaceOriginalColorScheme) private var originalColorScheme
    @Environment(\.oudsSurfaceColor) private var oudsSurfaceColor
    @Environment(\.oudsColoredSurfaceParentBackground) private var oudsColoredSurfaceParentBackground

    // MARK: Body

    func body(content: Content) -> some View {
        switch style {
        case let .filled(_, useDefaultBackground):
            if useDefaultBackground {
                filledColor(content: content)
            } else {
                content
            }
        case .outlined:
            content
        case let .elevated(useAlternativeBackground, onBackground):
            elevatedColor(content: content, useAlternativeBackground, onBackground)
        }
    }

    // MARK: Helper

    @ViewBuilder
    func filledColor(content: Content) -> some View {
        let color = switch interactionState {
        case .enabled:
            theme.colors.actionSupportEnabled
        case .hover:
            theme.colors.actionSupportHover
        case .pressed:
            theme.colors.actionSupportPressed
        case .disabled:
            theme.colors.actionSupportDisabled
        case .readOnly:
            // should not appear
            theme.colors.actionSupportDisabled
        }

        content.background(color)
    }

    @ViewBuilder
    private func elevatedColor(content: Content,
                               _ useAlternativeBackground: Bool,
                               _ onBackground: OUDSElevatedCardOnBackgroundColor) -> some View
    {
        let onBackgroundColor: Color = switch onBackground {
        case .primary:
            theme.colors.bgPrimary.color(for: currentColorScheme)
        case .secondary:
            theme.colors.bgSecondary.color(for: currentColorScheme)
        case .tertiary:
            theme.colors.bgTertiary.color(for: currentColorScheme)
        case .inverseLow:
            theme.colors.bgInverseLow.color(for: currentColorScheme)
        case .inverseHigh:
            theme.colors.bgInverseHigh.color(for: currentColorScheme)
        case .modalSheet:
            theme.colors.overlayModalSheet.color(for: currentColorScheme)
        case .coloredSurface:
            oudsColoredSurfaceParentBackground
//            if let originalColorScheme {
//                oudsSurfaceColor.color(for: originalColorScheme)
//            } else {
//                theme.colors.bgPrimary.color(for: currentColorScheme)
//            }
        }

        let color = switch interactionState {
        case .enabled:
            useAlternativeBackground ? theme.colors.actionSupportEnabled : theme.card.colorElevatedBackgroundEnabled
        case .hover:
            theme.colors.actionSupportHover
        case .pressed:
            theme.colors.actionSupportPressed
        case .disabled:
            useAlternativeBackground ? theme.colors.actionSupportDisabled : theme.card.colorElevatedBackgroundDisabled
        case .readOnly:
            // should not appear
            theme.colors.actionSupportDisabled
        }

        content.background {
            ZStack {
                // If card is on ``OUDSColoredSurface``, use the original `SwiftUI.ColorScheme` because
                // it could be inversed according to the color applyed to the surface
                onBackgroundColor
                color.color(for: currentColorScheme)
            }
        }
    }

    var schemes: ColorScheme {
        print("o:\(String(describing: originalColorScheme)), c:\(currentColorScheme)")
        return currentColorScheme
    }
}
