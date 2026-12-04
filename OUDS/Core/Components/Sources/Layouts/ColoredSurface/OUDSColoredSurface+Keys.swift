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
    /// Updated by the ``OUDSColoredSurface``, the value tells that component (or `View`) is on colored surface and
    /// which mode is applied.
    /// From this mode it is possible to get some properties to let component adjust its content.
    /// - the color applied on surface from token : See `OUDSColoredSurface.SurfaceColor/colorToken(in:)` or `OUDSThme/colorToken(from:)`
    /// - the use monochrome flag : See `OUDSColoredSurface.SurfaceColor/useMonochrome(in:)` or `OUDSThme/useMonochrome(from:)
    @Entry public var oudsColoredSurfaceMode: OUDSColoredSurface.SurfaceColor? // TODO: #533 - Pas de prefix "oudus"

    /// The original `SwifTUI.ColorScheme`before to be modified by the ``OUDSColoredSurface`` if needed.
    @Entry public var oudsColoredSurfaceOriginalColorScheme: ColorScheme?
}
