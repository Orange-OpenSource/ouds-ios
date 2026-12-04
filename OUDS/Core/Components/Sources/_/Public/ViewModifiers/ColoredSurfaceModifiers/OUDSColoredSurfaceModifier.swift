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

/// `ViewModifier` which helps to apply a predefined color mode on a view.
/// This mode is based on `OUDSColoredSurface.SurfaceColor` and defines which tyê of color scheme
/// and monochrome must be considered.
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
public struct OUDSColoredSurfaceModifier: ViewModifier {

    // MARK: - Stored properties

    let backgroundSurfaceColor: OUDSColoredSurface.SurfaceColor

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    // MARK: - Body

    public func body(content: Content) -> some View {
        content
            .background(color)
            .environment(\.oudsColoredSurfaceMode, backgroundSurfaceColor)
            .environment(\.oudsColoredSurfaceOriginalColorScheme, colorScheme)
            .environment(\.colorScheme, newColorScheme)
    }

    // /!\: Do not call .background with token, because the body of this modifier is not called
    // before the colorScheme is changed here by the newColorScheme variable.
    private var color: Color {
        theme.colorToken(from: backgroundSurfaceColor).color(for: colorScheme)
    }

    private var newColorScheme: ColorScheme {
        theme.colorModes.useColorScheme(for: backgroundSurfaceColor, colorScheme)
    }
}
