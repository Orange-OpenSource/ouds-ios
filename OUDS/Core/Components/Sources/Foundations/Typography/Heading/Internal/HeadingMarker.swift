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

/// Internal decorative marker displayed below a large ``OUDSHeading`` when the current theme supports it.
struct HeadingMarker: View {

    // MARK: Properties

    @Environment(\.theme) private var theme
    @Environment(\.layoutDirection) private var layoutDirection
    @Environment(\.isEnabled) private var isEnabled

    // MARK: Body

    var body: some View {
        if !theme.typography.headingLargeMarker {
            // Edge case during a theme switch (e.g. Orange to Sosh) that prevents crashes during redraw
            EmptyView()
        } else {
            Image(decorative: "ic_typography_heading_marker", bundle: theme.resourcesBundle)
                .renderingMode(.template)
                .toFlip(layoutDirection == .rightToLeft)
                .foregroundStyle(color)
                .padding(.top, theme.typography.spacePaddingBlockTopHeadingLargeMarker)
                .padding(.bottom, theme.typography.spacePaddingBlockBottomHeadingLargeMarker)
                .accessibilityHidden(true)
        }
    }

    // MARK: Helper

    private var color: MultipleColorSemanticToken {
        isEnabled ? theme.typography.colorContentMarker : theme.colors.contentDisabled
    }
}
