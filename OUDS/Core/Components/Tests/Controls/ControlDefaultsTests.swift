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
struct ControlDefaultsTests {

    private let title = LocalizedStringKey("Label")
    private let isOn = Binding.constant(false)
    private let checkboxState = Binding.constant(OUDSCheckboxIndicatorState.unselected)

    @Test func checkboxDefaults() {
        for checkbox in [OUDSCheckbox(isOn: isOn, accessibilityLabel: "Label"), OUDSCheckbox(isOn: isOn, accessibilityLabel: title)] {
            #expect(!checkbox.isError)
            #expect(!checkbox.isReadOnly)
        }
    }

    @Test func indeterminateCheckboxDefaults() {
        let checkboxes = [
            OUDSCheckboxIndeterminate(selection: checkboxState, accessibilityLabel: "Label"),
            OUDSCheckboxIndeterminate(selection: checkboxState, accessibilityLabel: title),
        ]
        for checkbox in checkboxes {
            #expect(!checkbox.isError)
            #expect(!checkbox.isReadOnly)
        }
    }

    @Test func radioDefaults() {
        for radio in [OUDSRadio(isOn: isOn, accessibilityLabel: "Label"), OUDSRadio(isOn: isOn, accessibilityLabel: title)] {
            #expect(!radio.isError)
            #expect(!radio.isReadOnly)
        }
    }

    @Test func switchDefaults() {
        for control in [OUDSSwitch(isOn: isOn, accessibilityLabel: "Label"), OUDSSwitch(isOn: isOn, accessibilityLabel: title)] {
            #expect(!control.isReadOnly)
        }
    }

    @Test func checkboxItemDefaults() {
        for item in [OUDSCheckboxItem("Label", isOn: isOn), OUDSCheckboxItem(title, isOn: isOn)] {
            expectItemDefaults(item.layoutData, orientation: .default)
            #expect(item.action == nil)
        }
    }

    @Test func indeterminateCheckboxItemDefaults() {
        let items = [
            OUDSCheckboxItemIndeterminate("Label", selection: checkboxState),
            OUDSCheckboxItemIndeterminate(title, selection: checkboxState),
        ]
        for item in items {
            expectItemDefaults(item.layoutData, orientation: .default)
            #expect(item.action == nil)
        }
    }

    @Test func radioItemDefaults() {
        for item in [OUDSRadioItem("Label", isOn: isOn), OUDSRadioItem(title, isOn: isOn)] {
            expectItemDefaults(item.layoutData, orientation: .default)
            #expect(item.action == nil)
        }
    }

    @Test func switchItemDefaults() {
        for item in [OUDSSwitchItem("Label", isOn: isOn), OUDSSwitchItem(title, isOn: isOn)] {
            expectItemDefaults(item.layoutData, orientation: .reversed)
        }
    }

    private func expectItemDefaults(_ data: ControlItemLabel.LayoutData, orientation: ControlItem.Orientation) {
        #expect(data.extraLabel == nil)
        #expect(data.description == nil)
        #expect(data.icon == nil)
        #expect(!data.isOutlined)
        #expect(!data.isError)
        #expect(data.errorText == nil)
        #expect(!data.isReadOnly)
        #expect(!data.hasDivider)
        #expect(!data.constrainedMaxWidth)
        #expect(data.orientation == orientation)
    }

    @Test func checkboxPickerDefaults() {
        let picker = OUDSCheckboxPicker(selections: .constant([Int]()), checkboxes: [.init(tag: 1, label: "Option")])

        #expect(!picker.isReversed)
        #expect(!picker.isError)
        #expect(!picker.isReadOnly)
        #expect(!picker.hasDivider)
        #expect(picker.customItemsSpacing == nil)
        guard case .vertical = picker.placement else {
            Issue.record("Expected vertical placement")
            return
        }
    }

    @Test func radioPickerDefaults() {
        let picker = OUDSRadioPicker(selection: .constant(1), radios: [.init(tag: 1, label: "Option")])

        #expect(!picker.isOutlined)
        #expect(!picker.isReversed)
        #expect(!picker.isError)
        #expect(!picker.isReadOnly)
        #expect(!picker.hasDivider)
        #expect(picker.customItemsSpacing == nil)
        guard case .vertical = picker.placement else {
            Issue.record("Expected vertical placement")
            return
        }
    }

    @Test func filterChipDefaults() {
        let image = OUDSImage(asset: Image(decorative: "icon"))
        let chips = [
            OUDSFilterChip(text: "Label") {},
            OUDSFilterChip(title) {},
            OUDSFilterChip(image: image, text: "Label") {},
            OUDSFilterChip(image: image, title) {},
            OUDSFilterChip(image: image, accessibilityLabel: "Label") {},
            OUDSFilterChip(image: image, accessibilityLabel: title) {},
        ]

        for chip in chips {
            #expect(!chip.selected)
        }
    }

    @Test func suggestionChipUsesDefaultLocalizationTable() {
        let title = LocalizedStringKey("ouds_test_default_table")
        let image = OUDSImage(asset: Image(decorative: "icon"))
        let textChip = OUDSSuggestionChip(title, bundle: .module) {}
        let textAndIconChip = OUDSSuggestionChip(image: image, title, bundle: .module) {}
        let iconChip = OUDSSuggestionChip(image: image, accessibilityLabel: title, bundle: .module) {}

        guard case let .text(text) = textChip.layout,
              case let .textAndIcon(textAndIconText, _, _) = textAndIconChip.layout,
              case let .icon(_, accessibilityLabel) = iconChip.layout
        else {
            Issue.record("Expected the text, text-and-icon, and icon layouts")
            return
        }

        #expect(text == "Text from the default table")
        #expect(textAndIconText == "Text from the default table")
        #expect(accessibilityLabel == "Text from the default table")
    }

    @Test func chipPickerDefaults() {
        let chips = [OUDSChipPickerData(tag: 1, layout: .text(text: "Option"))]
        let optionalSelection = Binding<Int?>.constant(nil)
        let untitledPickers = [
            OUDSChipPicker(selection: optionalSelection, chips: chips),
            OUDSChipPicker(selection: .constant(1), chips: chips),
            OUDSChipPicker(selections: .constant([]), chips: chips),
        ]
        let localizedPickers = [
            OUDSChipPicker(title: title, selection: optionalSelection, chips: chips),
            OUDSChipPicker(title: title, selection: .constant(1), chips: chips),
            OUDSChipPicker(title: title, selections: .constant([]), chips: chips),
        ]

        for picker in untitledPickers {
            #expect(picker.title == nil)
            #expect(picker.customItemsSpacing == nil)
        }
        for picker in localizedPickers {
            #expect(picker.title == "Label")
            #expect(picker.customItemsSpacing == nil)
        }
    }

    #if !os(watchOS) && !os(tvOS)
    @Test func textInputDefaults() {
        for input in [OUDSTextInput(label: "Label", text: .constant("")), OUDSTextInput(title, text: .constant(""))] {
            #expect(input.placeholder == nil)
            #expect(input.prefix == nil)
            #expect(input.suffix == nil)
            #expect(input.leadingIcon == nil)
            #expect(input.trailingAction == nil)
            #expect(input.helperText == nil)
            #expect(input.helperLink == nil)
            #expect(!input.isOutlined)
            #expect(!input.constrainedMaxWidth)
            #expect(input.status == .enabled)
        }
    }

    @Test func textAreaDefaults() {
        for input in [OUDSTextArea(label: "Label", text: .constant("")), OUDSTextArea(title, text: .constant(""))] {
            #expect(input.placeholder == nil)
            #expect(input.helperText == nil)
            #expect(input.helperLink == nil)
            #expect(!input.isOutlined)
            #expect(!input.constrainedMaxWidth)
            #expect(!input.constrainedMaxHeight)
            #expect(input.status == .enabled)
        }
    }

    @Test func passwordInputDefaults() {
        for input in [OUDSPasswordInput(label: "Label", password: .constant("")), OUDSPasswordInput(title, password: .constant(""))] {
            #expect(input.isHiddenPassword)
            #expect(input.placeholder == nil)
            #expect(input.prefix == nil)
            #expect(!input.lockIcon)
            #expect(input.helperText == nil)
            #expect(!input.isOutlined)
            #expect(!input.constrainedMaxWidth)
            #expect(input.status == .enabled)
        }
    }
    #endif
}
