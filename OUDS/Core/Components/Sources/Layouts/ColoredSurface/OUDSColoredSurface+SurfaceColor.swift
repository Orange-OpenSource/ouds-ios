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

// MARK: - OUDSColoredSurface.SurfaceColor

extension OUDSColoredSurface.SurfaceColor {

    /// Returns the colors semantic token depending to the color mode in theme.
    ///
    /// - Parameter theme: The theme used to get token
    /// - Returns: The colors to apply
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    public func colorToken(in theme: OUDSTheme) -> MultipleColorSemanticToken {
        theme.colorToken(from: self)
    }

    /// Should return a flag saying if monochrome mode must be considered.
    /// - Parameter theme: The theme used to get rules
    /// - Returns: The flag for monochrome mode depending to the theme rules
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    public func useMonochrome(in theme: OUDSTheme) -> Bool {
        theme.useMonochrome(from: self)
    }
}

// MARK: - OUDSTheme

extension OUDSTheme {

    /// Returns the colors semantic token depending to the color mode in theme.
    ///
    /// - Parameter mode: The color mode used.
    /// - Returns: The colors to apply
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    public func colorToken(from mode: MultipleColorModeSemanticToken) -> MultipleColorSemanticToken {
        colorModes.toColor(from: mode)
    }

    /// Returns a flag saying if monochrome mode must be considered.
    ///
    /// - Parameter mode: The color mode used.
    /// - Returns: The flag for monochrome mode depending to the theme rules
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    public func useMonochrome(from mode: MultipleColorModeSemanticToken) -> Bool {
        colorModes.isMonochrome(mode: mode)
    }
}
