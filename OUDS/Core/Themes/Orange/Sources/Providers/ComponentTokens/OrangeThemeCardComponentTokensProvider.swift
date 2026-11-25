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

/// A class which wraps all **component tokens of card** for card components.
/// Contains a reference to a semantic tokens provider to define the component tokens.
/// This provider implements `AllCardComponentTokensProvider` and `CardComponentTokens` to expose card tokens through `OUDSTheme`.
/// Custom themes can subclass ``OrangeThemeCardComponentTokensProvider`` to override individual tokens.
/// Card component tokens are defined with border semantic tokens from `AllBorderSemanticTokensProvider` and
/// color  semantic tokens from `AllColorSemanticTokensProvider`.
///
/// ```swift
///     // Define your own provider
///     class CustomCardComponentTokensProvider: OrangeThemeCardComponentTokensProvider {
///         override var borderRadiusRounded: BorderRadiusSemanticToken { borders.radiusDefault }
///     }
/// ```
///
/// You can also supply your own border semantic tokens provider:
///
/// ```swift
///     let cardComponentTokensProvider = OrangeThemeCardComponentTokensProvider(
///         borders: CustomBorderSemanticTokensProvider(),
///         colors: CustomColorSemanticTokensProvider())
/// ```
///
/// - Since: 3.3.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
open class OrangeThemeCardComponentTokensProvider: AllCardComponentTokensProvider {

    /// Provider of border semantic tokens to use for card borders
    public let borders: AllBorderSemanticTokensProvider

    /// Provider of color semantic tokens to use for card borders and backgrounds
    public let colors: AllColorSemanticTokensProvider

    #if DEBUG
    nonisolated(unsafe) private static var instanceCount: Int = 0
    #endif

    /// Defines a provider of component tokens dedicated to card components.
    /// - Parameters:
    ///    - borders: Provider for border semantic tokens. If nil, a default one will be used (``OrangeThemeBorderSemanticTokensProvider``).
    ///    - colors: Provider for color semantic tokens. If nil, uses ``OrangeThemeColorSemanticTokensProvider``.
    public init(borders: AllBorderSemanticTokensProvider? = nil,
                colors: AllColorSemanticTokensProvider? = nil)
    {
        OL.debug("Init of OrangeThemeCardComponentTokensProvider")
        self.borders = (borders ?? OrangeThemeBorderSemanticTokensProvider())
        self.colors = (colors ?? OrangeThemeColorSemanticTokensProvider())
        #if DEBUG
        Self.instanceCount++
        checkInstances(count: Self.instanceCount, for: "OrangeThemeCardComponentTokensProvider")
        #endif
    }

    deinit {
        #if DEBUG
        Self.instanceCount--
        #endif
    }

    // ଘ( ･ω･)_/ﾟ･:*:･｡☆
    // Note: So as to help the integration of generated code produced by the tokenator
    // the implementation of CardComponentTokens is not here but in Core/Themes/Orange/Values/ComponentTokens/OrangeTheme+CardComponentTokens.swift
    // This declaration of OrangeThemeCardComponentTokensProvider is here also to allow to write documentation.
}
