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

import OUDSTokensSemantic
import SwiftUI

extension EnvironmentValues {

    /// Updated by the ``OUDSColoredSurface``, the value tells that component (or `View`) needs to switch to monochrome.
    @Entry public var oudsUseMonochrome: Bool = false
}

extension EnvironmentValues {

    /// Updated by the ``OUDSColoredSurface``, the value tells the color token of the surface
    @Entry public var oudsSurfaceColor: MultipleColorSemanticToken = .init("")
}

extension EnvironmentValues {

    /// Updated by the ``OUDSColoredSurface``, the value tells the component (or `View`)  is on a colored surface or not.
    @Entry public var oudsOnColoredSurface: Bool = false
}

extension EnvironmentValues {

    /// The original `SwifTUI.ColorScheme`before to be modified by the ``OUDSColoredSurface`` if needed.
    @Entry var oudsOnColoredSurfaceOriginalColorScheme: ColorScheme? = nil

    /// The color applied on the surface before color scheme is inversed
    @Entry var oudsColoredSurfaceParentBackground: Color = .clear
}
