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
import OUDSTokensSemantic
import SwiftUI

struct CardBackgroundModifier: ViewModifier {

    // MARK: Properties

    let style: OUDSCardStyle
    let isLoading: Bool
    let interactionState: OUDSButtonInteractionState

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var currentColorScheme
    @Environment(\.coloredSurfaceMode) private var coloredSurfaceMode
    @Environment(\.coloredSurfaceOriginalColorScheme) private var originalColorScheme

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

    // MARK: Helpers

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
        let onBackgroundColor = switch onBackground {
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
            // use the default background color
            if let originalColorScheme, let coloredSurfaceMode, isValidColorMode(coloredSurfaceMode) {
                theme.colorToken(from: coloredSurfaceMode).color(for: originalColorScheme)
            } else {
                theme.colors.bgPrimary.color(for: currentColorScheme)
            }
        }

        let color = switch interactionState {
        case .enabled:
            useAlternativeBackground ? theme.colors.actionSupportEnabled : theme.card.colorBgElevatedEnabled
        case .hover:
            theme.colors.actionSupportHover
        case .pressed:
            theme.colors.actionSupportPressed
        case .disabled:
            useAlternativeBackground ? theme.colors.actionSupportDisabled : theme.card.colorBgElevatedDisabled
        case .readOnly:
            // Should not appear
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

    /// The supported color of backgroud
    func isValidColorMode(_ color: MultipleColorModeSemanticToken) -> Bool {
        if color == theme.colorModes.onBgPrimary { return true }
        if color == theme.colorModes.onBgSecondary { return true }
        if color == theme.colorModes.onBgTertiary { return true }
        if color == theme.colorModes.onBgInverseLow { return true }
        if color == theme.colorModes.onBgInverseHigh { return true }
        if color == theme.colorModes.onOverlaySurface { return true }
        return false
    }
}
