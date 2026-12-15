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

#if !os(watchOS)
// MARK: - OUDS Tab Item

/// The content of an item in ``OUDSLineTabs`` or ``OUDSContainedTabs``.
///
/// Tags must be unique within a group of tabs.
/// Labels and descriptions support raw, localized and rich text.
/// Images are decorative: the label should describe the tab.
///
/// - Since: 4.1.0
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
public struct OUDSTabItem<Tag: Hashable> {

    // MARK: Properties

    /// Stable, unique value identifying the tab.
    let tag: Tag

    /// The visible label of the tab.
    let label: OUDSTextualContent

    /// An optional description below the label.
    let description: OUDSTextualContent?

    /// An optional decorative image.
    let image: OUDSImage?

    /// An optional badge or tag, displayed at the trailing edge of the label or asset.
    let trailing: OUDSTabItemTrailing?

    /// Whether this tab can be activated.
    let isEnabled: Bool

    // MARK: Initializer

    /// Creates a tab. Provide a nonempty label and a tag unique within its group.
    ///
    /// - Parameters:
    ///   - tag: The tab's identity and the value written to the selection binding when activated.
    ///   - label: The visible and accessible label. In asset-only layout it is used only by assistive technologies.
    ///   - description: Optional secondary text.
    ///   - image: Optional decorative image, without SwiftUI modifiers on its asset.
    ///   - trailing: Optional badge or tag. Badge sizes are enforced by the tabs component.
    ///   - isEnabled: Whether the tab can be activated. Defaults to `true`.
    public init(
        tag: Tag,
        label: OUDSTextualContent,
        description: OUDSTextualContent? = nil,
        image: OUDSImage? = nil,
        trailing: OUDSTabItemTrailing? = nil,
        isEnabled: Bool = true)
    {
        self.tag = tag
        self.label = label
        self.description = description
        self.image = image
        self.trailing = trailing
        self.isEnabled = isEnabled
    }
}

// MARK: - OUDS Tabs Layout

/// Layout shared by all items in a group of tabs.
///
/// - Since: 4.1.0
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
@frozen public enum OUDSTabsLayout {

    /// A visible label, without an asset.
    case textOnly

    /// An asset before the label, respecting the reading direction.
    case textAndLeadingAsset

    /// An asset above the label.
    case textAndTopAsset

    /// An asset without visible text. The item's label is still required for accessibility.
    case assetOnly

    var hasAsset: Bool { self != .textOnly }
    var hasText: Bool { self != .assetOnly }
}

// MARK: - OUDS Tabs Distribution

/// How a group of tabs distributes its items within the available width.
///
/// - Since: 4.1.0
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
@frozen public enum OUDSTabsDistribution: Equatable {

    /// Distributes the items across the row. If the headers cannot fit, the row scrolls at their preferred widths.
    case justified

    /// Aligns items at the start of the row in reading order and scrolls when they do not fit.
    /// The optional scroll controls are disabled when their end of the row is visible.
    case startAligned(showsPreviousButton: Bool = true, showsNextButton: Bool = true)
}
#endif
