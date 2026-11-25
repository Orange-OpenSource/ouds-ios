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
import OUDSThemesContract

// swiftlint:disable type_name

/// A class which wraps all **component tokens of card** for card components.
/// Contains a reference to a semantic tokens provider to define the component tokens.
/// This provider implements `AllCardComponentTokensProvider` and `CardComponentTokens` to expose card tokens through `OUDSTheme`.
/// Card component tokens are defined with border semantic tokens from `AllBorderSemanticTokensProvider` and
/// color  semantic tokens from `AllColorSemanticTokensProvider`.
///
/// - Since: 3.3.0
final class OrangeCompactThemeCardComponentTokensProvider: AllCardComponentTokensProvider {

    /// Provider of border semantic tokens to use for card borders
    let borders: AllBorderSemanticTokensProvider

    /// Provider of colors semantic tokens to use for background colors
    let colors: AllColorSemanticTokensProvider

    #if DEBUG
    nonisolated(unsafe) private static var instanceCount: Int = 0
    #endif

    /// Defines a provider of component tokens dedicated to card components.
    /// - Parameters:
    ///     - borders: Provider for border semantic tokens. If nil, a default one will be used (``OrangeCompactThemeBorderSemanticTokensProvider``).
    ///     - colors:  Provider for colors semantic tokens. If nil, a default one will be used (``OrangeCompactThemeColorSemanticTokensProvider``).
    init(borders: AllBorderSemanticTokensProvider? = nil,
         colors: AllColorSemanticTokensProvider? = nil)
    {
        OL.debug("Init of OrangeCompactThemeCardComponentTokensProvider")
        self.borders = (borders ?? OrangeCompactThemeBorderSemanticTokensProvider())
        self.colors = (colors ?? OrangeCompactThemeColorSemanticTokensProvider())
        #if DEBUG
        Self.instanceCount++
        checkInstances(count: Self.instanceCount, for: "OrangeCompactThemeCardComponentTokensProvider")
        #endif
    }

    deinit {
        #if DEBUG
        Self.instanceCount--
        #endif
    }

    // ଘ( ･ω･)_/ﾟ･:*:･｡☆
    // Note: So as to help the integration of generated code produced by the tokenator
    // the implementation of CardComponentTokens is not here but in Core/Themes/OrangeCompact/Values/ComponentTokens/OrangeCompactTheme+CardComponentTokens.swift
    // This declaration of OrangeCompactThemeCardComponentTokensProvider is here also to allow to write documentation.
}

// swiftlint:enable type_name
