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

/// An country flag element that can be used at the leading or trailing position of a list item
/// such as ``OUDSStaticListItem`` or ``OUDSNavigationListItem``.
///
/// ``OUDSListItemFlag`` displays a country flag (i.e. image)
///
/// ## Code samples
///
/// ```swift
///     // Country flag with medium size (default)
///     OUDSListItemFlag(asset: Image(decorative: "il_flag_fr"), description: "France")
///
///     // Usage as leading element in a list item
///     OUDSStaticListItem(
///         data: OUDSListItemData(label: .textual("Information")),
///         leading: .flag(.init(asset: Image(decorative: "il_flag_fr"), description: "France"))
///     )
///
///     // Usage as trailing element in a list item
///     OUDSStaticListItem(
///         data: OUDSListItemData(label: .textual("Warning")),
///         trailing: .flag(.init(asset: Image(decorative: "il_flag_fr"), description: "France"))
///     )
/// ```
///
/// - Since: 3.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
public struct OUDSListItemFlag: View {

    // MARK: Properties

    private let asset: Image
    private let description: String

    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.listItemSize) private var itemSize
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    // MARK: Initializer

    /// Creates an icon element for use in a list item at the leading or trailing position.
    ///
    /// ```swift
    ///     // Decorative image
    ///     OUDSListItemFlag(asset: Image(decorative: "il_flag_fr"))
    /// ```
    ///
    /// - Parameters:
    ///   - asset: The asset contains the image
    ///   - description: The description of the country flag
    public init(asset: Image, description: String) {
        self.asset = asset
        self.description = description
    }

    // MARK: Body

    public var body: some View {
        OUDSImage(asset: asset, accessibilityLabel: description, renderingMode: .original)
            .aspectRatio(contentMode: .fit)
            .frame(width: flagWidth)
            .opacity(opacity)
            .componentDebugOverlay()
    }

    // MARK: Helpers

    private var opacity: Double {
        isEnabled ? theme.opacities.opaque : theme.opacities.disabled
    }

    private var flagWidth: SizeSemanticToken {
        let rawSize = if itemSize == .small {
            theme.listItem.sizeAssetSmall
        } else {
            theme.listItem.sizeAssetMedium
        }

        return rawSize * dynamicTypeSize.percentageRate / 100
    }
}
