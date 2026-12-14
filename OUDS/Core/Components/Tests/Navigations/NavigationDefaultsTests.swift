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
struct NavigationDefaultsTests {

    private let title = LocalizedStringKey("Label")
    private let data = OUDSListItemData(label: .textual("Label"))

    @Test func textLinkDefaults() {
        for link in [OUDSLink(text: "Label") {}, OUDSLink(title) {}] {
            #expect(link.size == .default)
            #expect(link.density == .default)
            guard case .textOnly = link.layout else {
                Issue.record("Expected a link without an image")
                continue
            }
        }
    }

    @Test func indicatorLinkDefaults() {
        for link in [OUDSLink(text: "Label", indicator: .next) {}, OUDSLink(title, indicator: .next) {}] {
            #expect(link.size == .default)
            #expect(link.density == .default)
            #expect(!link.isFullWidth)
        }
    }

    @Test func listItemDefaults() {
        let staticItem = OUDSStaticListItem(data: data)
        let actionItem = OUDSActionListItem(data: data) {}
        let navigationItem = OUDSNavigationListItem(data: data)

        #expect(staticItem.leading == nil)
        #expect(staticItem.trailing == nil)
        #expect(actionItem.leading == nil)
        #expect(actionItem.trailing == nil)
        #expect(navigationItem.leading == nil)
        #expect(navigationItem.trailing == nil)
        #expect(navigationItem.indicatorType == .next)
        #expect(navigationItem.action == nil)
    }

    #if !os(tvOS) && !os(watchOS) && !os(visionOS)
    @Test func navigationLinkDefaults() {
        let link = OUDSNavigationLink(data: data) { EmptyView() }

        #expect(link.leading == nil)
        #expect(link.trailing == nil)
        #expect(link.indicatorType == .next)
        guard case let .item(divider, background) = link.style else {
            Issue.record("Expected item style")
            return
        }
        #expect(divider)
        #expect(!background)
    }
    #endif

    @Test func listItemAvatarDefaults() {
        let avatar = OUDSListItemAvatar(type: .icon, size: .medium)

        #expect(avatar.badgeType == nil)
        #expect(avatar.accessibilityLabel.isEmpty)
    }

    @Test func listItemIconDefaults() {
        let icon = OUDSListItemIcon(status: .info, description: "Information")
        #expect(icon.size == .medium)
    }

    @Test func listItemImageDefaults() {
        let images = [
            OUDSListItemImage(asset: Image(decorative: "icon")),
            OUDSListItemImage(asyncImage: OUDSAsyncImage<EmptyView>(url: nil)),
            OUDSListItemImage(animatedImage: OUDSAnimatedImage(url: nil)),
        ]

        for image in images {
            #expect(image.description == nil)
            #expect(image.size == .medium)
            #expect(image.ratio == .square)
            #expect(image.contentMode == .fit)
        }
    }

    #if !os(watchOS) && !os(tvOS)
    @Test func toolbarItemDefaults() {
        let labelItem = OUDSToolBarItem(label: "Action")
        let iconItem = OUDSToolBarItem(icon: Image(decorative: "icon"), accessibilityLabel: "Action")

        guard case .action(type: .label(_, emphasized: false, accessibilityHint: nil, action: nil), style: .default) = labelItem.content else {
            Issue.record("Expected a label item without an action")
            return
        }
        guard case .action(type: .icon(_, _, accessibilityHint: nil, badgeType: nil, action: nil), style: .default) = iconItem.content else {
            Issue.record("Expected an icon item without an action")
            return
        }
    }

    @Test func navigationStackDefaults() {
        let stack = OUDSNavigationStack { EmptyView() }
        #expect(stack.hideBackButtonLabel)
    }
    #endif
}
