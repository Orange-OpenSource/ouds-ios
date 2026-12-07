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

@testable import OUDSComponents
import OUDSTokensSemantic
import SwiftUI
import Testing

@MainActor
struct LayoutDefaultsTests {

    @Test func dividerDefaults() {
        #expect(OUDSHorizontalDivider().color == .default)
        #expect(OUDSVerticalDivider().color == .default)
    }

    @Test func imageDefaults() {
        let asset = Image(decorative: "icon")
        let image = OUDSImage(asset: asset)
        let localizedImage = OUDSImage(asset: asset, accessibilityLabel: LocalizedStringKey("Label"))

        #expect(image.accessibilityLabel == nil)
        for image in [image, localizedImage] {
            #expect(!image.flipped)
            #expect(image.renderingMode == .template)
        }
    }

    @Test func animatedImageResourceDefaults() {
        let image = OUDSAnimatedImage(named: "icon")

        guard case let .bundleResource(_, fileExtension, bundle) = image.source else {
            Issue.record("Expected a bundled image")
            return
        }
        #expect(fileExtension == nil)
        #expect(bundle == Bundle.main)
    }

    @Test func horizontalStackAlignmentDefaults() {
        // The spacing type selects the overload; omitting spacing matches both.
        let fixedSpacing = OUDSHStack(spacing: nil as SpaceSemanticToken?) { EmptyView() }
        let adaptiveSpacing = OUDSHStack(spacing: nil as MultipleSpaceSemanticToken?) { EmptyView() }

        #expect(fixedSpacing.alignment == .center)
        #expect(adaptiveSpacing.alignment == .center)
    }

    @Test func verticalStackAlignmentDefaults() {
        let fixedSpacing = OUDSVStack(spacing: nil as SpaceSemanticToken?) { EmptyView() }
        let adaptiveSpacing = OUDSVStack(spacing: nil as MultipleSpaceSemanticToken?) { EmptyView() }

        #expect(fixedSpacing.alignment == .center)
        #expect(adaptiveSpacing.alignment == .center)
    }
}
