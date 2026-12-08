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
import SwiftUI
import Testing

@MainActor
struct IndicatorDefaultsTests {

    private let title = LocalizedStringKey("Label")

    @Test func standardBadgeDefaults() {
        for badge in [OUDSBadgeStandard(accessibilityLabel: "Label"), OUDSBadgeStandard(accessibilityLabel: title)] {
            #expect(badge.configuration.size == .extraSmall)
            #expect(badge.configuration.status == .neutral)
        }
    }

    @Test func iconBadgeDefaults() {
        for badge in [OUDSBadgeIcon(status: .info, accessibilityLabel: "Label"), OUDSBadgeIcon(status: .info, accessibilityLabel: title)] {
            #expect(badge.configuration.size == .extraSmall)
        }
    }

    @Test func countBadgeDefaults() {
        for badge in [OUDSBadgeCount(1, accessibilityLabel: "Label"), OUDSBadgeCount(1, accessibilityLabel: title)] {
            #expect(badge.configuration.size == .medium)
            #expect(badge.configuration.status == .neutral)
        }
    }

    @Test func tagDefaults() {
        for tag in [OUDSTag(label: "Label"), OUDSTag(title)] {
            #expect(tag.appearance == .muted)
            #expect(tag.shape == .rounded)
            #expect(tag.size == .default)
            guard case let .regular(_, status) = tag.type else {
                Issue.record("Expected a status tag")
                continue
            }
            #expect(status.category == .neutral)
            #expect(status.leading == .none)
        }
    }

    @Test func loadingTagDefaults() {
        for tag in [OUDSTag(loadingLabel: "Label"), OUDSTag(loadingKey: title)] {
            #expect(tag.appearance == .emphasized)
            #expect(tag.shape == .rounded)
            #expect(tag.size == .default)
            guard case let .loading(_, progress) = tag.type else {
                Issue.record("Expected a loading tag")
                continue
            }
            #expect(progress == nil)
        }
    }

    @Test func skeletonDefaults() {
        let rectangle: OUDSSkeleton<Rectangle> = OUDSSkeleton()
        let roundedRectangle = OUDSSkeleton(cornerRadius: 8)

        #expect(rectangle.securityMargin)
        #expect(roundedRectangle.securityMargin)
    }

    @Test func categoricalTagDefaults() {
        for tag in [OUDSCategoricalTag(label: "Label"), OUDSCategoricalTag(title)] {
            #expect(tag.category == .category1)
            #expect(tag.shape == .rounded)
            #expect(tag.size == .default)
            guard case .regular(_, configuration: .none) = tag.content else {
                Issue.record("Expected no leading element or loading state")
                continue
            }
        }
    }

    @Test func loadingCategoricalTagDefaults() {
        for tag in [OUDSCategoricalTag(loadingLabel: "Label"), OUDSCategoricalTag(loadingKey: title)] {
            #expect(tag.category == .category1)
            #expect(tag.shape == .rounded)
            #expect(tag.size == .default)
            guard case .loading(_, progress: nil) = tag.content else {
                Issue.record("Expected an indeterminate loading tag")
                continue
            }
        }
    }

    @Test(arguments: [0.0, 0.75])
    func tagsPreserveDeterminateLoadingProgress(_ progress: Double) {
        for tag in [OUDSTag(loadingLabel: "Label", progress: progress), OUDSTag(loadingKey: title, progress: progress)] {
            expectLoadingContent(tag.type, progress: progress)
        }

        let categoricalTags = [
            OUDSCategoricalTag(loadingLabel: "Label", progress: progress, category: .category2),
            OUDSCategoricalTag(loadingKey: title, progress: progress, category: .category2),
        ]
        for tag in categoricalTags {
            #expect(tag.category == .category2)
            expectLoadingContent(tag.content, progress: progress)
        }
    }

    private func expectLoadingContent(_ content: TagContent<some Any>, progress: Double) {
        guard case let .loading(label, actualProgress) = content else {
            Issue.record("Expected a loading tag")
            return
        }
        #expect(label == "Label")
        #expect(actualProgress == progress)
    }

    @Test func circularProgressDefaults() {
        let determinate = OUDSCircularProgressIndicator(progress: 0.5).configuration
        let indeterminate = OUDSCircularProgressIndicator().configuration

        for configuration in [determinate, indeterminate] {
            #expect(configuration.status == .neutral)
            #expect(configuration.track)
            #expect(configuration.gapSize == .default)
            #expect(configuration.size == 48)
            #expect(configuration.helperTextType == nil)
            #expect(configuration.accessibilityName == nil)
            #expect(configuration.accessibilityState == nil)
        }
        #expect(determinate.animated)
    }

    @Test func determinateLinearProgressDefaults() {
        guard case let .determinate(configuration) = OUDSLinearProgressIndicator(progress: 0.5).configuration else {
            Issue.record("Expected determinate progress")
            return
        }

        #expect(configuration.status == .neutral)
        #expect(configuration.track)
        #expect(!configuration.stopIndicator)
        #expect(configuration.helperText == .percent(description: nil, alignment: .center))
        #expect(configuration.gapSize == .default)
        #expect(configuration.animated)
        #expect(configuration.accessibilityName == nil)
        #expect(configuration.accessibilityState == nil)
    }

    @Test func indeterminateLinearProgressDefaults() {
        guard case let .indeterminate(configuration) = OUDSLinearProgressIndicator().configuration else {
            Issue.record("Expected indeterminate progress")
            return
        }

        #expect(configuration.status == .neutral)
        #expect(configuration.track)
        #expect(configuration.helperText == nil)
        #expect(configuration.helperTextAlignment == .center)
        #expect(configuration.gapSize == .default)
        #expect(configuration.accessibilityName == nil)
        #expect(configuration.accessibilityState == nil)
    }
}
