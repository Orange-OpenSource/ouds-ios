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

import SwiftUI

// MARK: - OUDS Card Style
/// Describes the visual style of an ``OUDSCard`` and ``OUDSActionCard``, defining how their background, borders
/// and elevation are rendered.
///
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
@frozen public enum OUDSCardStyle {

    /// A card with a filled background, with no border and no elevation.
    ///
    /// - Parameters:
    ///    - hasDivider: If `true`, a divider is displayed inside the card to visually separate its content.  Default `false`
    ///    - useDefaultBackground: If `true` (default), the card uses the default themed background color.
    ///      If `false`, the card does not apply any background, letting the content define its own background.
    case filled(hasDivider: Bool = false, useDefaultBackground: Bool = true)

    /// A card with no background fill, but with a visible border around its content.
    case outlined

    /// A card with an elevation (shadow) effect, with no visible border.
    ///
    /// - Parameters
    ///    - useAlternativeBackground: Controls the display of the alternative color background which provide a different visual appearance. Defaults to `false`.
    ///    - onBackground: The background color on which the card is displayed. `coloredSurface` by default.
    case elevated(useAlternativeBackground: Bool = false,
                  onBackground: OUDSElevatedCardOnBackgroundColor = .coloredSurface)
}

// MARK: - OUDS Elevated Card On Background Color

/// Represents the possible background colors on which an ``OUDSCard`` and  an ``OUDSActionCard`` in elevated style can be displayed.
///
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, tvOS 16, *)
@frozen public enum OUDSElevatedCardOnBackgroundColor {
    /// Card is on surface with `primary` color
    case primary

    /// Card is on surface with `secondary` color
    case secondary

    /// Card is on surface with `tertiary` color
    case tertiary

    /// Card is on surface with `inverseLow` color
    case inverseLow

    /// Card is on surface with `inverseHigh` color
    case inverseHigh

    /// Card is displayed in a modal sheet
    case modalSheet

    /// Card is displayed in ``OUDSColoredSurface``
    case coloredSurface
}
