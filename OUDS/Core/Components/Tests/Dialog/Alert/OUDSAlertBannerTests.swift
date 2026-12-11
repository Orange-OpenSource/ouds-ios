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

/// Tests some values for `OUDSAlertBanner` component.
struct OUDSAlertBannerTests {

    @MainActor
    @Test func announcesByDefault() {
        let banner = OUDSAlertBanner(layout: .center(label: "Alert"))
        #expect(!banner.disableVoiceOverAnnouncement)
    }

    // MARK: - ActionLink Tests

    @Test
    func `alert banner action link position by default must be top trailing`() {
        let actionLink = OUDSAlertBanner.ActionLink(text: "Action") {}
        #expect(actionLink.position == .topTrailing)
    }

    @Test
    func `alert banner center layout action link is top trailing and triggers action`() {
        var clicked = false
        let layout = OUDSAlertBanner.HorizontalAlignment.center(label: "Label", action: (label: "Action", onClick: { clicked = true }))
        let actionLink = layout.actionLink
        #expect(actionLink?.position == .topTrailing)
        actionLink?.action()
        #expect(clicked)
    }

    // MARK: - Layout Default Values Tests

    @Test
    func `alert banner center layout default values`() {
        let layout = OUDSAlertBanner.HorizontalAlignment.center(label: "Label")
        if case .warning = layout.status {
            #expect(layout.actionLink == nil)
            #expect(layout.description == nil)
            #expect(layout.onClose == nil)
            #expect(layout.verticalAlignment == .top)
            #expect(layout.isCentered)
        } else {
            Issue.record("Default status should be warning")
        }
    }

    @Test
    func `alert banner start layout default values`() {
        let layout = OUDSAlertBanner.HorizontalAlignment.start(label: "Label")
        if case .warning = layout.status {
            #expect(layout.description == nil)
            #expect(layout.actionLink == nil)
            #expect(layout.onClose == nil)
            #expect(layout.verticalAlignment == .top)
            #expect(!layout.isCentered)
        } else {
            Issue.record("Default status should be warning")
        }
    }

    // MARK: - Vertical Alignment Tests

    @Test
    func `alert banner vertical alignment defaults to top`() {
        let layout = OUDSAlertBanner.HorizontalAlignment.start(label: "Label", status: .info)
        #expect(layout.verticalAlignment == .top)
    }

    @Test(arguments: [OUDSAlertBanner.VerticalAlignment.center, .top])
    func `alert banner start supports both vertical alignments`(verticalAlignment: OUDSAlertBanner.VerticalAlignment) {
        let layout = OUDSAlertBanner.HorizontalAlignment.start(label: "Label", status: .info, alignment: verticalAlignment)
        #expect(layout.verticalAlignment == verticalAlignment)
    }

    // MARK: - Status Tests

    @Test
    func `alert banner neutral status does not have icon by default`() {
        let neutralStatus = OUDSAlertStatus.neutral()
        if case let .neutral(icon) = neutralStatus {
            #expect(icon == nil, "Icon must be nil for neutral status")
        } else {
            Issue.record("Status should be neutral")
        }
    }

    @Test
    func `alert banner accent status does not have icon by default`() {
        let accentStatus = OUDSAlertStatus.accent()
        if case let .accent(icon) = accentStatus {
            #expect(icon == nil, "Icon must be nil for accent status")
        } else {
            Issue.record("Status should be accent")
        }
    }

    // MARK: - Accessibility Priority Tests

    @MainActor
    @Test
    func `alert banner components priority must be text then action link then close button`() {
        #expect(OUDSAlertBanner.textsAccessibilityPriority > OUDSAlertBanner.actionLinkAccessibilityPriority)
        #expect(OUDSAlertBanner.actionLinkAccessibilityPriority > OUDSAlertBanner.closeButtonAccessibilityPriority)
    }
}
