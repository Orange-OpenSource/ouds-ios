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
import SwiftUI

struct TagLabelStyle: LabelStyle {

    // MARK: Stored properties

    let appearance: OUDSTag.Appearance
    let shape: OUDSTag.Shape
    let size: OUDSTag.Size
    let type: TagContent<OUDSTag.Status>

    @Environment(\.theme) private var theme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize: DynamicTypeSize

    // MARK: Body

    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .center, spacing: spacing) {
            configuration.icon
                .frame(width: assetSize, height: assetSize, alignment: .center)

            configuration.title
        }
        .modifier(TagPaddingsAndSizeModifier(size: size, hasIcon: hasIcon))
        .modifier(TagAspectModifier(appearance: appearance, shape: shape, type: type))
    }

    // MARK: Helpers

    private var hasIcon: Bool {
        switch type {
        case let .regular(_, status):
            switch status.leading {
            case .icon, .bullet:
                true
            default:
                false
            }
        case .loading:
            true
        }
    }

    private var spacing: CGFloat {
        switch size {
        case .default:
            theme.tag.spaceColumnGapDefault
        case .small:
            theme.tag.spaceColumnGapSmall
        }
    }

    private var assetSize: CGFloat {
        let rawSize = switch size {
        case .default:
            theme.tag.sizeAssetDefault
        case .small:
            theme.tag.sizeAssetSmall
        }
        return rawSize * (dynamicTypeSize.isLargeTextUsed ? dynamicTypeSize.percentageRate / 100 : 1)
    }
}
