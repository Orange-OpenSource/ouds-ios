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
    let isLoading: Bool
    let interactionState: OUDSButtonInteractionState

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var currentColorScheme
    @Environment(\.oudsColoredSurfaceOriginalColorScheme) private var originalColorScheme
    @Environment(\.oudsColoredSurfaceMode) private var coloredSurfaceMode

    // MARK: Body

    func body(content: Content) -> some View {
        switch style {
        case let .filled(_, useDefaultBackground):
            if useDefaultBackground || isLoading {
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

        let backgroundColor = isLoading ? theme.colors.actionSupportLoading : color

        content.background(backgroundColor)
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
            // If not on colored surface or on unvalid color
            // use the default bg color
            if let originalColorScheme, let coloredSurfaceMode,
               isValideColorMode(coloredSurfaceMode)
            {
                theme.colorToken(from: coloredSurfaceMode).color(for: originalColorScheme)
            } else {
                theme.colors.bgPrimary.color(for: currentColorScheme)
            }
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

        let backgroundColor = (isLoading ? theme.colors.actionSupportLoading : color).color(for: currentColorScheme)

        content.background {
            ZStack {
                onBackgroundColor
                backgroundColor
            }
        }
    }

    // MARK: - Private helper

    /// The supported color of backgroud
    func isValideColorMode(_ color: MultipleColorModeSemanticToken) -> Bool {
        if color == theme.colorModes.onBgPrimary ||
            color == theme.colorModes.onBgSecondary ||
            color == theme.colorModes.onBgTertiary ||
            color == theme.colorModes.onBgInverseLow ||
            color == theme.colorModes.onBgInverseHigh ||
            color == theme.colorModes.onOverlayModal
        {
            true
        } else {
            false
        }
    }
}
