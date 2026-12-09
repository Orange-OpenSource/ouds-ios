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
    /// From this mode it is possible to get some properties to let component adjust its conten like the color applied on surface from token
    /// or if monochrome must be used.
    @Entry public var coloredSurfaceMode: OUDSColoredSurface.SurfaceColor?

    /// The original `SwiftUI.ColorScheme`before to be modified by the ``OUDSColoredSurface`` if needed.
    @Entry public var coloredSurfaceOriginalColorScheme: ColorScheme?
}
