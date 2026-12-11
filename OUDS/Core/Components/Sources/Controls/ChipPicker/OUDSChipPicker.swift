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

#if !os(watchOS) && !os(tvOS)
import OUDSFoundations
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

/// A picker allowing to expose several *filter chips* and proposing single or multiple selections.
///
/// Each chip contains a "tag", i.e. a supposed to be unique value.
/// The picker will expose choosen values through this "tag".
/// It has also some configuration elements which will override the one applied to nested ``OUDSFilterChip``.
///
/// ## Edge To Edge
///
/// As all chips collection is horizontally scrollable, the component must be edge to edge to avoid chips to be cropped by the margin.
///
/// ## Accessibility considerations
///
/// *Voice Over* will use several elements to describe the component.
/// The picker itself does no have any defined accessiiblity value, label or identifier ; it remains in the users hands to define which one will be used.
/// However if defined in the ``OUDSChipPickerData`` the items inside the picker will have such accessibility identifiers.
///
/// ## Code samples
///
/// ```swift
///     // Define the elements to display in filter chip using OUDSChipPickerData.
///     enum Drink: String, CaseIterable {
///         case virginHolyLava, ipaBeer, mineralWater
///     }
///
///     var someDataToPopulate: [OUDSChipPickerData<Drink>] {
///         [
///             OUDSChipPickerData(tag: Drink.virginHolyLava,
///                                layout: .textAndImage("Virgin Holy Lava", image: OUDSImage(asset: Image(systemName: "flame")))),
///
///             OUDSChipPickerData(tag: Drink.ipaBeer,
///                                layout: .textAndImage("IPA Beer", image: OUDSImage(asset: Image(systemName: "dog.fill")))),
///
///             OUDSChipPickerData(tag: Drink.mineralWater,
///                                layout: .textAndImage("Mineral water", image: OUDSImage(asset: Image(systemName: "waterbottle.fill")))),
///         ]
///     }
///
///     /// Single selection case
///
///     // Prepare the selection, with a value previously selected
///     // Use the data and the binding for the picker.
///     @State var selection: Drink = .mineralWater
///
///     // Here the picker with title, selection and data
///     OUDSChipPicker(title: "Select a drink", selection: $selection, chips: someDataToPopulate)
///
///     /// Multiple selection case
///
///     // Prepare the selection, with a value previously selected
///     // Use the data and the binding for the picker.
///     @State var selections: [Drink] = [.mineralWater]
///
///     // Here the picker with title, selection and data
///     OUDSChipPicker(title: "Select a drink", selections: $selections, chips: someDataToPopulate)
/// ```
///
/// ## Design documentation
///
/// There is no online specification as this component is not an official OUDS one.
///
/// ## Theme rendering
///
/// ### Orange
///
/// ![A chip picker component in light and dark modes with Orange theme](component_chipPicker_Orange)
///
/// ### Orange Compact
///
/// ![A chip picker component in light and dark modes with Orange Compact theme](component_chipPicker_OrangeCompact)
///
/// ### Sosh
///
/// ![A chip picker component in light and dark modes with Sosh theme](component_chipPicker_Sosh)
///
/// ### Wireframe
///
/// ![A chip picker component in light and dark modes with Wireframe theme](component_chipPicker_Wireframe)
///
/// - Since: 0.17.0
@available(iOS 15, macOS 13, visionOS 1, *)
public struct OUDSChipPicker<Tag: Hashable>: View {

    /// The list of data to wrap in ``OUDSFilterChip`` inside this picker
    private let chips: [OUDSChipPickerData<Tag>]

    /// The title of the picker
    let title: String?

    /// The type of selection
    var selectionType: SelectionType

    /// The custom spacing to apply between items by user
    let customItemsSpacing: SpaceSemanticToken?

    @Environment(\.theme) private var theme

    /// The type of selection
    enum SelectionType {
        /// Single selection with tag of the selected chip, but selection can be empty
        case singleOrNone(Binding<Tag?>)

        /// Single selection with tag of the selected chip
        case single(Binding<Tag>)

        /// Multiple selection with tags of the selected chips
        case multiple(Binding<[Tag]>)
    }

    // MARK: - Init

    // swiftlint:disable function_default_parameter_at_end
    /// Defines the single selection picker view which displays using ``OUDSFilterChip`` view the ``OUDSChipPickerData``.
    /// The user will be able to choose zero or one option in this picker.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: "Category", selection: $selection, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: The title of the picker, can be nil
    ///    - selection: The current selected value
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: String? = nil, selection: Binding<Tag?>, chips: [OUDSChipPickerData<Tag>], itemsSpacing: SpaceSemanticToken? = nil) {
        if let title, title.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = title?.localized()
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .singleOrNone(selection)
    }

    /// Defines the single selection picker view with a localized title, looking up the key in the given bundle.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: LocalizedStringKey("picker_title"), bundle: Bundle.module, selection: $selection, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: A `LocalizedStringKey` for the picker title, or `nil` if no title
    ///    - tableName: The name of the `.strings` file, or `nil` for the default
    ///    - bundle: The bundle in which to look up the localized string. Defaults to `Bundle.main`.
    ///    - selection: The current selected value
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: LocalizedStringKey?,
                tableName: String? = nil,
                bundle: Bundle = .main,
                selection: Binding<Tag?>,
                chips: [OUDSChipPickerData<Tag>],
                itemsSpacing: SpaceSemanticToken? = nil)
    {
        let resolvedTitle = title.map { $0.resolved(tableName: tableName, bundle: bundle) }
        if let resolvedTitle, resolvedTitle.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = resolvedTitle
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .singleOrNone(selection)
    }

    /// Defines the single selection picker view which displays using ``OUDSFilterChip`` view the ``OUDSChipPickerData``
    /// The user will be able to choose only one option in this picker.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: "Category", selection: $selection, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: The title of the picker, can be nil
    ///    - selection: The current selected value
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: String? = nil, selection: Binding<Tag>, chips: [OUDSChipPickerData<Tag>], itemsSpacing: SpaceSemanticToken? = nil) {
        if let title, title.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = title?.localized()
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .single(selection)
    }

    /// Defines the single selection picker view with a localized title, looking up the key in the given bundle.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: LocalizedStringKey("picker_title"), bundle: Bundle.module, selection: $selection, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: A `LocalizedStringKey` for the picker title, or `nil` if no title
    ///    - tableName: The name of the `.strings` file, or `nil` for the default
    ///    - bundle: The bundle in which to look up the localized string. Defaults to `Bundle.main`.
    ///    - selection: The current selected value
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: LocalizedStringKey?,
                tableName: String? = nil,
                bundle: Bundle = .main,
                selection: Binding<Tag>,
                chips: [OUDSChipPickerData<Tag>],
                itemsSpacing: SpaceSemanticToken? = nil)
    {
        let resolvedTitle = title.map { $0.resolved(tableName: tableName, bundle: bundle) }
        if let resolvedTitle, resolvedTitle.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = resolvedTitle
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .single(selection)
    }

    /// Defines the multiple selection picker view which displays using ``OUDSFilterChip`` view the ``OUDSChipPickerData``.
    /// The user will be able to choose zero or one or seevral options in this picker.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: "Tags", selections: $selections, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: The title of the picker, can be nil
    ///    - selections: Current selected values
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: String? = nil, selections: Binding<[Tag]>, chips: [OUDSChipPickerData<Tag>], itemsSpacing: SpaceSemanticToken? = nil) {
        if let title, title.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = title?.localized()
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .multiple(selections)
    }

    /// Defines the multiple selection picker view with a localized title, looking up the key in the given bundle.
    ///
    /// ```swift
    ///     OUDSChipPicker(title: LocalizedStringKey("picker_title"), bundle: Bundle.module, selections: $selections, chips: data)
    /// ```
    ///
    /// - Parameters:
    ///    - title: A `LocalizedStringKey` for the picker title, or `nil` if no title
    ///    - tableName: The name of the `.strings` file, or `nil` for the default
    ///    - bundle: The bundle in which to look up the localized string. Defaults to `Bundle.main`.
    ///    - selections: Current selected values
    ///    - chips: The raw data to wrap in ``OUDSFilterChip`` for display
    ///    - itemsSpacing: The custom spacing to apply between items, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(title: LocalizedStringKey?,
                tableName: String? = nil,
                bundle: Bundle = .main,
                selections: Binding<[Tag]>,
                chips: [OUDSChipPickerData<Tag>],
                itemsSpacing: SpaceSemanticToken? = nil)
    {
        let resolvedTitle = title.map { $0.resolved(tableName: tableName, bundle: bundle) }
        if let resolvedTitle, resolvedTitle.isEmpty {
            OL.warning("The title of the OUDSChipPicker is empty, prefer nil instead")
        }
        self.title = resolvedTitle
        self.chips = chips
        customItemsSpacing = itemsSpacing
        selectionType = .multiple(selections)
    }

    // swiftlint:enable function_default_parameter_at_end

    // MARK: - Body

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedSmall) {
            if let title, !title.isEmpty {
                Text(title)
                    .bodyStrongLarge(theme)
                    .accessibilityAddTraits(.isHeader)
                    .gridMargin(.horizontal)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: itemsSpacing) {
                    ForEach(chips, id: \.tag) { chipData in
                        filterChip(from: chipData) {
                            toggle(tag: chipData.tag)
                        }
                    }
                }
                .gridMargin(.horizontal)
            }
        }
        .padding(.vertical, theme.spaces.fixedSmall)
        .componentDebugOverlay()
    }

    // MARK: - Helpers

    /// If user does not define a custom spacing, use a default one
    private var itemsSpacing: SpaceSemanticToken {
        customItemsSpacing ?? theme.spaces.fixedSmall
    }

    @ViewBuilder
    private func filterChip(from data: OUDSChipPickerData<Tag>, action: @escaping () -> Void) -> some View {
        if let a11yidentifier = data.accessibilityIdentifier {
            _filterChip(from: data, action: action).accessibilityIdentifier(a11yidentifier)
        } else {
            _filterChip(from: data, action: action)
        }
    }

    @ViewBuilder
    private func _filterChip(from data: OUDSChipPickerData<Tag>, action: @escaping () -> Void) -> some View {
        let selected = selected(tag: data.tag)
        switch data.layout {
        case let .text(text):
            OUDSFilterChip(text: text, selected: selected, action: action)
        case let .image(image):
            OUDSFilterChip(image: image, accessibilityLabel: image.accessibilityLabel ?? "", selected: selected, action: action)
        case let .textAndImage(text, image):
            OUDSFilterChip(image: image, text: text, selected: selected, action: action)
        }
    }

    private func selected(tag: Tag) -> Bool {
        switch selectionType {
        case let .singleOrNone(binding):
            binding.wrappedValue != nil && binding.wrappedValue == tag
        case let .single(binding):
            binding.wrappedValue == tag
        case let .multiple(binding):
            binding.wrappedValue.contains { $0 == tag }
        }
    }

    private func toggle(tag: Tag) {
        switch selectionType {
        case let .singleOrNone(binding):
            if binding.wrappedValue == tag { // If selected the already selected value, unselect
                binding.wrappedValue = nil
            } else {
                binding.wrappedValue = tag
            }
        case let .single(binding):
            binding.wrappedValue = tag
        case let .multiple(binding):
            let index = binding.wrappedValue.firstIndex(of: tag)
            if let index {
                binding.wrappedValue.remove(at: index)
            } else {
                binding.wrappedValue.append(tag)
            }
        }
    }
}
#endif
