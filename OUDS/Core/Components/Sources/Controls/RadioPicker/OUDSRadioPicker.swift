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

/// A picker allowing to expose several radio buttons and choose only one within the others.
/// Each radio button contains a "tag", i.e. a supposed to be unique value.
/// The picker will expose the choosen value through this "tag".
/// It has also some configuration elements which will override the one applied to nested ``OUDSRadioItem`` (divider, read only and error mode, layout and outlined)
///
/// ## Accessibility considerations
///
/// *Voice Over* will use several elements to describe the component: if component disabled / read only, if error context, the label and helper texts and a custom radio trait.
/// The picker itself does no have any defined accessiiblity value, label or identifier ; it remains in the users hands to define which one will be used.
/// However if defined in the ``OUDSRadioPickerData`` the items inside the picker will have such accessibility identifiers.
///
/// ## Forbidden by design
///
/// The design system does not allow to have ``OUDSRadioItem`` in both an error situation and a read only state.
/// The design system does not allow to have ``OUDSRadioItem`` in both an error situation and a disabled state.
/// The design system does not allow to have ``OUDSRadioItem`` in both a read only and a disabled state.
///
/// ## Code samples
///
/// ```swift
///     // Define the elements to display in radio buttons using OUDSRadioPickerData.
///     // This object has the same properties as the OUDSRadioItem,
///     // and some of them are optional withdefault values set
///     var someDataToPopulate: [OUDSRadioPickerData<String>] {
///         [
///             OUDSRadioPickerData<String>(tag: "Choice_1",
///                                         label: "Virgin Holy Lava",
///                                         extraLabel: "Very spicy",
///                                         description: "No alcohol, only tasty flavors",
///                                         image: OUDSImage(asset: Image(systemName: "flame")),
///
///             OUDSRadioPickerData<String>(tag: "Choice_2",
///                                         label: "IPA beer",
///                                         description: "From Brewdog company",
///                                         image: OUDSImage(asset: Image(systemName: "dog.fill")),
///
///             OUDSRadioPickerData<String>(tag: "Choice_3",
///                                         label: "Mineral water",
///                                         image: OUDSImage(asset: Image(systemName: "waterbottle.fill")),
///         ]
///     }
///
///     // Prepare the selection, with a value previously selected
///     // Use the data and the binding for the picker.
///     @State var selection: String = "Choice_1"
///
///     // Here the picker is vertical
///     OUDSRadioPicker(selection: $selection, radios: someDataToPopulate)
///
///     // The picker can apply some settings to all its radio buttons.
///     // It can be also horitzontal with a scroll indicator.
///     // Here all the radio buttons are in read-only mode and use a reversed layout.
///     OUDSRadioPicker(selection: $selection,
///                     radios: someDataToPopulate,
///                     isReversed: true,
///                     isReadOnly: true,
///                     placement: .horitzontal(true))
/// ```
///
/// ## Design documentation
///
/// There is no online specification as this component is not an official OUDS one
///
/// ## Theme rendering
///
/// ### Orange
///
/// ![A radio picker component in light and dark modes with Orange theme](component_radioPicker_Orange)
///
/// ### Orange Compact
///
/// ![A radio picker component in light and dark modes with Orange Compact theme](component_radioPicker_OrangeCompact)
///
/// ### Sosh
///
/// ![A radio picker component in light and dark modes with Sosh theme](component_radioPicker_Sosh)
///
/// ### Wireframe
///
/// ![A radio picker component in light and dark modes with Wirefraùe theme](component_radioPicker_Wireframe)
///
/// - Since: 0.14.0
@available(iOS 15, macOS 13, visionOS 1, *)
public struct OUDSRadioPicker<Tag>: View where Tag: Hashable {

    // MARK: - Properties

    /// The list of data to wrap in ``OUDSRadiooItem`` inside this picker
    private let radios: [OUDSRadioPickerData<Tag>]

    /// The tag of the selected radio button
    var selection: Binding<Tag>

    /// The type of layout the picker must have
    let placement: OUDSRadioPickerPlacement

    /// Overrides any configuration applied to embedded ``OUDSRadioItem`` and forces them to apply the outlined layout
    let isOutlined: Bool

    /// Overrides any configuration applied to embedded ``OUDSRadioItem`` and forces them to apply the reversed layout
    let isReversed: Bool

    /// Overrides any configuration applied to embedded ``OUDSRadioItem`` and forces them to error mode
    let isError: Bool

    /// Overrides any configuration applied to embedded ``OUDSRadioItem`` and forces them to read only mode
    let isReadOnly: Bool

    /// Overrides any configuration applied to embedded ``OUDSRadioItem`` and displays a divider (except for the last one)
    let hasDivider: Bool

    /// The custom spacing to apply between items by user
    let customItemsSpacing: SpaceSemanticToken?

    @Environment(\.theme) private var theme

    // MARK: - Init

    /// Defines the picker view which displays using ``OUDSRadioItem`` view the ``OUDSRadioPickerData``
    ///
    /// ```swift
    ///     OUDSRadioPicker(selection: $selection, radios: [
    ///         OUDSRadioPickerData(tag: "a", label: "Option A"),
    ///         OUDSRadioPickerData(tag: "b", label: "Option B"),
    ///     ])
    /// ```
    ///
    /// - Parameters:
    ///    - selection: The current selected value
    ///    - radios: The raw data to wrap in ``OUDSRadioItem`` for display
    ///    - placement: How radio buttons must be placed (default set to *vertical*)
    ///    - isOutlined: If *true*, force all ``OUDSRadioItem`` to be outlined (default set to *false*)
    ///    - isReversed: If *true*, force all ``OUDSRadioItem`` to have reversed layout (default set to *false*)
    ///    - isError: If *true*, force all ``OUDSRadioItem`` to be in error mode (default set to *false*)
    ///    - isReadOnly: If *true*, force all ``OUDSRadioItem`` to be in read only mode (default set to *false*)
    ///    - hasDivider: If *true*, force all ``OUDSRadioItem`` except the last one to have a divider (default set to *false*)
    ///    - itemsSpacing: The custom spacing to apply between utems, default set to *nl*. If *nil* token *theme.spaces.fixedNone* will be used.
    public init(selection: Binding<Tag>,
                radios: [OUDSRadioPickerData<Tag>],
                placement: OUDSRadioPickerPlacement = .vertical,
                isOutlined: Bool = false,
                isReversed: Bool = false,
                isError: Bool = false,
                isReadOnly: Bool = false,
                hasDivider: Bool = false,
                itemsSpacing: SpaceSemanticToken? = nil)
    {
        self.selection = selection
        self.radios = radios
        self.placement = placement
        self.isOutlined = isOutlined
        self.isReversed = isReversed
        self.isError = isError
        self.isReadOnly = isReadOnly
        self.hasDivider = hasDivider
        customItemsSpacing = itemsSpacing
        verifySelection()
    }

    // MARK: - Body

    public var body: some View {
        switch placement {
        case let .horizontal(showsIndicator):
            ScrollView(.horizontal, showsIndicators: showsIndicator) {
                HStack(alignment: .center, spacing: itemsSpacing) {
                    content(for: radios)
                }
            }
            .componentDebugOverlay()
        case .vertical:
            VStack(alignment: .leading, spacing: itemsSpacing) {
                content(for: radios)
            }
            .componentDebugOverlay()
        }
    }

    private func content(for radios: [OUDSRadioPickerData<Tag>]) -> some View {
        ForEach(radios, id: \.tag) { radio in
            if let a11yidentifier = radio.accessibilityIdentifier {
                content(for: radio,
                        noDivider: radios[radios.count - 1].tag == radio.tag) // No divider for last item
                    .accessibilityIdentifier(a11yidentifier)
            } else {
                content(for: radio,
                        noDivider: radios[radios.count - 1].tag == radio.tag) // No divider for last item
            }
        }
    }

    private func content(for radio: OUDSRadioPickerData<Tag>, noDivider: Bool) -> some View {
        OUDSRadioItem(radio.label,
                      isOn: selection.wrappedValue == radio.tag ? .constant(true) : .constant(false),
                      extraLabel: radio.extraLabel,
                      description: radio.description,
                      image: radio.icon,
                      isOutlined: isOutlined ? true : radio.isOutlined,
                      isReversed: isReversed ? true : radio.isReversed,
                      isError: isError ? true : radio.isError,
                      isReadOnly: isReadOnly ? true : radio.isReadOnly,
                      hasDivider: hasDivider && !noDivider ? true : radio.hasDivider)
        {
            selection.wrappedValue = radio.tag
        }
    }

    // MARK: - Helpers

    /// If user does not define a custom spacing, use a default one
    private var itemsSpacing: SpaceSemanticToken {
        customItemsSpacing ?? theme.spaces.fixedNone
    }

    /// Checks if the given selection is available only one time within the radio configurations.
    /// If not, displays a error message in the logs.
    private func verifySelection() {
        let selection = selection.wrappedValue
        let selectionCount = radios.count(where: { $0.tag == selection })
        if selectionCount == 0 {
            OL.error("It seems the selection '\(selection)' is not available inside the radio buttons. Be sure the value is available in only one tag.")
        } else if selectionCount > 1 {
            OL.error("It seems the selection '\(selection)' is available more than one time. Be sure the value is available in only one tag.")
        }
    }
}
#endif
