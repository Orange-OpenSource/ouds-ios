# Controls

@Metadata {
    @PageImage(purpose: icon, source: "ic_folder_categories")
    @PageImage(purpose: card, source: "ic_folder_categories")
}

Some components can be used for **controls** and **inputs**.

## Overview

### Chat input

@TabNavigator {
    @Tab("Orange") {
        ![A chat input component in light and dark modes with Orange theme](component_chatInput_Orange)
    }
    @Tab("Orange Compact") {
        ![A chat input component in light and dark modes with Orange Compact theme](component_chatInput_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A chat input component in light and dark modes with Sosh theme](component_chatInput_Sosh)
    }
    @Tab("Wireframe") {
        ![A chat input component in light and dark modes with Wireframe theme](component_chatInput_Wireframe)
    }
}

``OUDSChatInput`` is a multiline message composer based on ``OUDSTextArea``. 
It keeps the text area's label, placeholder, helper text, helper link, validation statuses, and outlined style, then adds a send button and optional app-specific icon actions.

The editor starts at one line and grows up to `numberOfLinesBeforeScroll` lines before scrolling. This parameter defaults to 10 (`OUDSChatInput.maxLines`) for both initializers; values from 2 through 10 are the documented range.

The send button calls the `sendAction` closure. The component does not send the message or clear the bound text automatically. 
In `.readOnly` and `.disabled` statuses, both the send button and additional action buttons are disabled. 
Both initializers accept additional icon buttons and optional `bottomSlot` content, which is displayed between the icon buttons and the send button.

```swift
@State var message = ""

OUDSChatInput(label: "Message",
              text: $message,
              placeholder: "Write a message",
              numberOfLinesBeforeScroll: 4,
              bottomButtons: [
                  OUDSChatInput.BottomIconButton(image: OUDSImage(name: "functional-actions-attachment")) {
                      addAttachment()
                  }
              ]) {
    sendMessage(message)
    message = ""
}
```

Use ``OUDSTextArea`` when a form field is needed without a send button or chat-specific actions. See its documentation for helper text variants, character counts, and helper links.

### Checkboxes

#### Checkbox (only)

@TabNavigator {
    @Tab("Orange") {
        ![A checkbox component in light and dark modes with Orange theme](component_checkbox_Orange)
    }
    @Tab("Orange Compact") {
        ![A checkbox component in light and dark modes with Orange Compact theme](component_checkbox_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A checkbox component in light and dark modes with Sosh theme](component_checkbox_Sosh)
    }
    @Tab("Wireframe") {
        ![A checkbox component in light and dark modes with Wireframe theme](component_checkbox_Wireframe)
    }
}

The library proposes layout to add in your views some checkboxes components, even if this type of component is not iOS-native one.
You can use a simple checkbox without any labels and images using ``OUDSCheckbox``.
This checkbox can provide two values (selected and unselected) or three values (selected, unselected and indeterminate) with ``OUDSCheckboxIndeterminate``.

```swift
// A simple checkbox, with only an indicator
// The component must be instanciated with a string parameter used as accessibility label that will be
// vocalized by Voice Over.

// The isOn parameter can have only two values: true (selected), false (unselected)
OUDSCheckbox(isOn: $isOn, accessibilityLabel: "Select the element")

// The selection parameter can have only three values: selected, unselected and indeterminate
OUDSCheckboxIndeterminate(selection: $selection, accessibilityLabel: "Select the element")
```

#### Checkbox item

@TabNavigator {
    @Tab("Orange") {
        ![A checkbox item component in light and dark modes with Orange theme](component_checkboxItem_Orange)
    }
    @Tab("Orange Compact") {
        ![A checkbox item component in light and dark modes with Orange Compact theme](component_checkboxItem_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A checkbox item component in light and dark modes with Sosh theme](component_checkboxItem_Sosh)
    }
    @Tab("Wireframe") {
        ![A checkbox item component in light and dark modes with Wireframe theme](component_checkboxItem_Wireframe)
    }
}

The library proposes also a checkbox which has in its layout some labels and icons.
The indicator can be leading or trailing.
It can be be used for two-states (``OUDSCheckboxItem``) or three-states management (``OUDSCheckboxItemIndeterminate``).

```swift
// A leading checkbox with a label, with only two states
OUDSCheckboxItem("Hello world", isOn: $isOn)

// A leading checkbox with a label, an helper text, and exposing a three-values-based state with selection binding
OUDSCheckboxItemIndeterminate("Dead Robot Zombie Cop",
                              selection: $selection,
                              description: "from Outer Space II")

// A three-states checkbox on error, the error message being an OUDSTextualContent (raw, localized or rich)
OUDSCheckboxItemIndeterminate("Dead Robot Zombie Cop",
                              selection: $selection,
                              isError: true,
                              errorText: .rich(AttributedString(markdown: "Please select **at least one** item"))) // Manage in your side errors for init

// A trailing checkbox with a label, an helper text, an icon, a divider and is about an error
// with a reversed layout, and exposing only two states through isOn binding
OUDSCheckboxItem("We live in a fabled world",
                 isOn: $isOn,
                 description: "Of dreaming boys and wide-eyed girls",
                 image: OUDSImage(asset: Image(decorative: "ic_heart")),
                 isReversed: true,
                 isError: true,
                 hasDivider: true)

// An error message is an OUDSTextualContent: raw, localized or rich text
OUDSCheckboxItem("We live in a fabled world",
                 isOn: $isOn,
                 isError: true,
                 errorText: .rich(AttributedString(markdown: "You **must** accept the ToS"))) // Manage in your side errors for init
```

#### Checkbox picker

@TabNavigator {
    @Tab("Orange") {
        ![A checkbox picker component in light and dark modes with Orange theme](component_checkboxPicker_Orange)
    }
    @Tab("Orange Compact") {
        ![A checkbox picker component in light and dark modes with Orange Compact theme](component_checkboxPicker_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A checkbox picker component in light and dark modes with Sosh theme](component_checkboxPicker_Sosh)
    }
    @Tab("Wireframe") {
        ![A checkbox picker component in light and dark modes with Wireframe theme](component_checkboxPicker_Wireframe)
    }
}

Checkboxes can be embedded in a checkbox picker (`OUDSCheckboxPicker`) so as to let the users to select one or more items within several.

```swift
// Define the elements to display in checkboxes using OUDSCheckboxPickerData.
// This object has the same properties as the OUDSCheckboxItem,
// and some of them are optional with default values set
var someDataToPopulate: [OUDSCheckboxPickerData<String>] {
    [
         OUDSCheckboxPickerData<String>(tag: "Choice_1",
                                        label: "Virgin Holy Lava",
                                        description: "No alcohol, only tasty flavors",
                                        image: OUDSImage(asset: Image(systemName: "flame"))),

         OUDSCheckboxPickerData<String>(tag: "Choice_2",
                                        label: "IPA beer",
                                        description: "From Brewdog company",
                                        image: OUDSImage(asset: Image(systemName: "dog.fill"))),

         OUDSCheckboxPickerData<String>(tag: "Choice_3",
                                        label: "Mineral water",
                                        image: OUDSImage(asset: Image(systemName: "waterbottle.fill"))),
    ]
}

// Prepare the selection, with a value previously selected
// Use the data and the binding for the picker.
@State var selections: [String] = ["Choice_1"] // or empty if nothing selected
// Here the picker is vertical by default
OUDSCheckboxPicker(selections: $selections, checkboxes: someDataToPopulate)

// The picker can be vertical and have a root item with a label and a counter
OUDSCheckboxPicker(selections: $selections,
                  placement: .verticalRooted(label, .textAndCount))

// The picker can apply some settings to all its radio buttons.
// It can be also horizontal with a scroll indicator.
// Here all the the checkboxes are in read only mode and use reversed layout.
// Here the picker is horizontal and shows the scroll indicator
OUDSCheckboxPicker(selections: $selections,
                   checkboxes: someDataToPopulate)
                   isReversed: true,
                   isReadOnly: true,
                   placement: .horizontal(true))
```

### Radios

#### Radio (only)

@TabNavigator {
    @Tab("Orange") {
        ![A radio button component in light and dark modes with Orange theme](component_radio_Orange)
    }
    @Tab("Orange Compact") {
        ![A radio button component in light and dark modes with Orange Compact theme](component_radio_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A radio button component in light and dark modes with Sosh theme](component_radio_Sosh)
    }
    @Tab("Wireframe") {
        ![A radio button component in light and dark modes with Wireframe theme](component_radio_Wireframe)
    }
}

The library proposes layout to add in your views some radio buttons components, even if this type of component is not iOS-native one.
You can use a simple radio without any labels and images thanks to ``OUDSRadio``.

```swift
// A simple radio, with only an indicator
// The component must be instanciated with a string parameter used as accessibility label that will
// be vocalized by Voice Over.
OUDSRadio(isOn: $isOn, accessibilityLabel: "Select the element")
```

#### Radio item

@TabNavigator {
    @Tab("Orange") {
        ![A radio item component in light and dark modes with Orange theme](component_radioItem_Orange)
    }
    @Tab("Orange Compact") {
        ![A radio item component in light and dark modes with Orange Compact theme](component_radioItem_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A radio item component in light and dark modes with Sosh theme](component_radioItem_Sosh)
    }
    @Tab("Wireframe") {
        ![A radio item component in light and dark modes with Wireframe theme](component_radioItem_Wireframe)
    }
}

The library proposes also a radio which has in its layout some labels and icons (``OUDSRadioItem``).
The indicator can be leading or trailing.

```swift
// A leading radio with a label
OUDSRadioItem("Lucy in the Sky with Diamonds", isOn: $isOn)

// A trailing radio with a label, an additional label, a description, a tinted icon,
// a divider and is about an error with a reversed layout
OUDSRadioItem("Lucy in the Sky with Diamonds",
              isOn: $isOn,
              extraLabel: "The Beatles",
              description: "1967",
              image: OUDSImage(asset: Image(decorative: "ic_heart")),
              isReversed: true,
              isError: true,
              hasDivider: true)

// A radio with a raw (non-tinted) image and RTL flip support
OUDSRadioItem("Lucy in the Sky with Diamonds",
              isOn: $isOn,
              image: OUDSImage(asset: Image(decorative: "il_someImage"),
                               flipped: layoutDirection == .rightToLeft,
                               renderingMode: .original))

// An error message is an OUDSTextualContent: raw, localized or rich text
OUDSRadioItem("Lucy in the Sky with Diamonds",
              isOn: $isOn,
              isError: true,
              errorText: .rich(AttributedString(markdown: "Please select **one flavor**"))) // Manage in your side errors for init
```

#### Radio picker

@TabNavigator {
    @Tab("Orange") {
        ![A radio picker component in light and dark modes with Orange theme](component_radioPicker_Orange)
    }
    @Tab("Orange Compact") {
        ![A radio picker component in light and dark modes with Orange Compact theme](component_radioPicker_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A radio picker component in light and dark modes with Sosh theme](component_radioPicker_Sosh)
    }
    @Tab("Wireframe") {
        ![A radio picker component in light and dark modes with Wireframe theme](component_radioPicker_Wireframe)
    }
}

Radio items can be embedded in a radio picker so as to let the users to select only one item within several (`OUDSRadioPicker`).

```swift
// Define the elements to display in radio buttons using OUDSRadioPickerData.
// This object has the same properties as the OUDSRadioItem,
// and some of them are optional withdefault values set
var someDataToPopulate: [OUDSRadioPickerData<String>] {
    [
            OUDSRadioPickerData<String>(tag: "Choice_1",
                                        label: "Virgin Holy Lava",
                                        extraLabel: "Very spicy",
                                        description: "No alcohol, only tasty flavors",
                                        image: OUDSImage(asset: Image(systemName: "flame"))),

            OUDSRadioPickerData<String>(tag: "Choice_2",
                                        label: "IPA beer",
                                        description: "From Brewdog company",
                                        image: OUDSImage(asset: Image(systemName: "dog.fill"))),

            OUDSRadioPickerData<String>(tag: "Choice_3",
                                        label: "Mineral water",
                                        image: OUDSImage(asset: Image(systemName: "waterbottle.fill"))),
    ]
}

// Prepare the selection, with a value previously selected
// Use the data and the binding for the picker.
@State var selection: String = "Choice_1"

// Here the picker is vertical
OUDSRadioPicker(selection: $selection, radios: someDataToPopulate)
```

### Switches

#### Switch (only)

@TabNavigator {
    @Tab("Orange") {
        ![A switch component in light and dark modes with Orange theme](component_switch_Orange)
    }
    @Tab("Orange Compact") {
        ![A switch component in light and dark modes with Orange Compact theme](component_switch_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A switch component in light and dark modes with Sosh theme](component_switch_Sosh)
    }
    @Tab("Wireframe") {
        ![A switch component in light and dark modes with Wireframe theme](component_switch_Wireframe)
    }
}

The library proposes a new layout for the switch component. The native one is not used.
You can use a simple switch without any labels and images thanks to the ``OUDSSwitch``.

```swift
// A simple switch, with only an indicator
// The component must be instanciated with a string parameter used as accessibility label that will be
// vocalized by Voice Over.

// The isOn parameter can have only two values: true (selected), false (unselected)
OUDSSwitch(isOn: $isOn, accessibilityLabel: "Select the element")
```

#### Switch item

@TabNavigator {
    @Tab("Orange") {
        ![A switch item component in light and dark modes with Orange theme](component_switchItem_Orange)
    }
    @Tab("Orange Compact") {
        ![A switch item component in light and dark modes with Orange Compact theme](component_switchItem_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A switch item component in light and dark modes with Sosh theme](component_switchItem_Sosh)
    }
    @Tab("Wireframe") {
        ![A switch item component in light and dark modes with Wireframe theme](component_switchItem_Wireframe)
    }
}

The library proposes also a switch which has in its layout some labels and icons (``OUDSSwitchItem``).
The indicator can be leading or trailing.

```swift
// A leading switch with a label and exposing the state through isOn binding
OUDSSwitchItem("Hello world", isOn: $isOn)

// A leading switch with a label and a description
OUDSSwitchItem("Dead Robot Zombie Cop",
               isOn: $isOn,
               description: "from Outer Space II")

// A trailing switch with a label, a description, a tinted icon, a divider and is about an error
// with an inverse layout
OUDSSwitchItem("We live in a fabled world",
                isOn: $isOn,
                description: "Of dreaming boys and wide-eyed girls",
                image: OUDSImage(asset: Image(decorative: "ic_heart")),
                isReversed: true,
                isError: true,
                hasDivider: true)

// A trailing switch with a raw (non-tinted) image and RTL flip support
OUDSSwitchItem("We live in a fabled world",
                isOn: $isOn,
                image: OUDSImage(asset: Image(decorative: "il_someImage"),
                                 flipped: layoutDirection == .rightToLeft,
                                 renderingMode: .original))

// An error message is an OUDSTextualContent: raw, localized or rich text
OUDSSwitchItem("We live in a fabled world",
               isOn: $isOn,
               isError: true,
               errorText: .rich(AttributedString(markdown: "You **must** enable it"))) // Manage in your side errors for init
```

### Chips

#### Suggestion

@TabNavigator {
    @Tab("Orange") {
        ![A suggestion chip component in light and dark modes with Orange theme](component_suggestionChip_Orange)
    }
    @Tab("Orange Compact") {
        ![A suggestion chip component in light and dark modes with Orange Compact theme](component_suggestionChip_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A suggestion chip component in light and dark modes with Sosh theme](component_suggestionChip_Sosh)
    }
    @Tab("Wireframe") {
        ![A suggestion chip component in light and dark modes with Wireframe theme](component_suggestionChip_Wireframe)
    }
}

The library proposes suggestion (``OUDSSuggestionChip``) chip component to make some predicitve or recommended selection.

```swift
// Suggestion chip with icon only
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Heart") {}

// Suggestion chip with raw icon (not tinted)
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), accessibilityLabel: "Brand") {}

// Layout with text only
OUDSSuggestionChip(text: "Heart") {}

// Layout with text and icon
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_heart")), text: "Heart") {}

// Layout with text and raw icon (not tinted)
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), text: "Brand") {}
```

#### Filter

@TabNavigator {
    @Tab("Orange") {
        ![A fiter chip component in light and dark modes with Orange theme](component_filterChip_Orange)
    }
    @Tab("Orange Compact") {
        ![A fiter chip component in light and dark modes with Orange Compact theme](component_filterChip_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A fiter chip component in light and dark modes with Sosh theme](component_filterChip_Sosh)
    }
    @Tab("Wireframe") {
        ![A fiter chip component in light and dark modes with Wireframe theme](component_filterChip_Wireframe)
    }
}

The library proposes filter chip component (``OUDSFilterChip``) to make some filtering with selected or unselected options.

```swift
// Filter chip with icon only as selected
OUDSFilterChip(image: OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Heart", selected: true) {}

// Filter chip with raw icon (not tinted)
OUDSFilterChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), accessibilityLabel: "Brand") {}

// Filter chip with text only as not selected
OUDSFilterChip(text: "Heart") {}

// Filter chip with text and icon in selected state
OUDSFilterChip(image: OUDSImage(asset: Image("ic_heart")), text: "Heart", selected: true) {}

// Filter chip with text and raw icon (not tinted)
OUDSFilterChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), text: "Brand") {}
```


#### Chip picker

@TabNavigator {
    @Tab("Orange") {
        ![A chip picker component in light and dark modes with Orange theme](component_chipPicker_Orange)
    }
    @Tab("Orange Compact") {
        ![A chip picker component in light and dark modes with Orange Compact theme](component_chipPicker_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A chip picker component in light and dark modes with Sosh theme](component_chipPicker_Sosh)
    }
    @Tab("Wireframe") {
        ![A chip picker component in light and dark modes with Wireframe theme](component_chipPicker_Wireframe)
    }
}

The library proposes a chip picker (`OUDSChipPicker`) to make easily filtering with two kinds of selection:
- **single or none**: to select or unselect one option only
- **single**: to select at least one option
- **multiple**: to select several options

```swift
// Define the elements to display in filter chip using OUDSChipPickerData.
enum Drink: String, CaseIterable {
    case virginHolyLava, ipaBeer, mineralWater
}

var someDataToPopulate: [OUDSChipPickerData<Drink>] {
    [
        OUDSChipPickerData(tag: Drink.virginHolyLava,
                          layout: .textAndIcon("Virgin Holy Lava",
                                               image: OUDSImage(asset: Image(systemName: "flame")))),

        OUDSChipPickerData(tag: Drink.ipaBeer,
                           layout: .textAndIcon("IPA Beer",
                                                image: OUDSImage(asset: Image(systemName: "dog.fill")))),

        OUDSChipPickerData(tag: Drink.mineralWater,
                           layout: .textAndIcon("Mineral water",
                                                image: OUDSImage(asset: Image(systemName: "waterbottle.fill")))),
    ]
}

// MARK: - Simple selection, one or zero

// Prepare the selection, with a value previously selected
// Use the data and the binding for the picker.
@State var selection: Drink? = .mineralWater

// Here the picker with title, selection and data
OUDSChipPicker(title: "Select a drink", selection: $selection, chips: someDataToPopulate)

// MARK: - Simple selection

// Prepare the selection, with a value previously selected
// Use the data and the binding for the picker.
@State var selection: Drink = .mineralWater

// Here the picker with title, selection and data
OUDSChipPicker(title: "Select a drink", selection: $selection, chips: someDataToPopulate)

// MARK: - Multiple selection

// Prepare the selection, with a value previously selected
// Use the data and the binding for the picker.
@State var selections: [Drink] = [.mineralWater]

// Here the picker with title, selection and data
OUDSChipPicker(title: "Select a drink", selections: $selections, chips: someDataToPopulate)
```

### Password input

@TabNavigator {
    @Tab("Orange") {
        ![A password input component in light and dark modes with Orange theme](component_passwordInput_Orange)
    }
    @Tab("Orange Compact") {
        ![A password input component in light and dark modes with Orange Compact theme](component_passwordInput_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A password input component in light and dark modes with Sosh theme](component_passwordInput_Sosh)
    }
    @Tab("Wireframe") {
        ![A password input component in light and dark modes with Wireframe theme](component_passwordInput_Wireframe)
    }
}

The library provides an `OUDSPasswordInput` based on a `OUDSTextInput` to let user provides password in a secure text field.

```swift
// The password to display and edit
@State var password: String = ""

// A basic password input with label
OUDSPasswordInput(label: "Password", password: $password)

// Add a leading icon and helper text to more context
OUDSPasswordInput(label: "Password", password: $password, lockIcon: true, helperText: "Your password must be between 8 and 20 characters long.")

// Password with prefix
OUDSPasswordInput(label: "Password", password: $password, prefix: "CORP-")

// The helper text is an OUDSTextualContent: raw (string literal), localized or rich text
OUDSPasswordInput(label: "Password", password: $password, helperText: .localized("password_helper", bundle: Bundle.module))
OUDSPasswordInput(label: "Password",
                  password: $password,
                  helperText: .rich(AttributedString(markdown: "You should use a **strong password**"))) // Manage in your side errors for init

// With an error message, also an OUDSTextualContent
OUDSPasswordInput(label: "Password", password: $password, status: .error(message: "The password is too weak"))
```

### Pin Code Input

@TabNavigator {
    @Tab("Orange") {
        ![A Pin Code input component in light and dark modes with Orange theme](component_pinCodeInput_Orange)
    }
    @Tab("Orange Compact") {
        ![A Pin Code input component in light and dark modes with Orange theme](component_pinCodeInput_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A Pin Code input component in light and dark modes with Orange theme](component_pinCodeInput_Sosh)
    }
    @Tab("Wireframe") {
        ![A Pin Code input component in light and dark modes with Orange theme](component_pinCodeInput_Wireframe)
    }
}

The library provides an `OUDSPinCodeInput` to let user provides PIN code or OTP code with only digits.

```swift
// The value with the code
@State private var pinCode: String = ""

// By default, the PIN code input displays four boxes
OUDSPinCodeInput($pinCode)

// Select six or eight boxes explicitly, with optional helper text
OUDSPinCodeInput($pinCode, length: .eight, helperText: "Enter your 8 secret digits")

// The component can be used in error contexts
OUDSPinCodeInput($pinCode, length: .six, status: .error(message: "The OTP code you entered is not correct"))

// The helper text and the error message are OUDSTextualContent values: raw, localized or rich text
OUDSPinCodeInput($pinCode, helperText: .localized("pin_helper", bundle: Bundle.module))
OUDSPinCodeInput($pinCode,
                 helperText: .rich(AttributedString(markdown: "Enter the **one-time code** sent to your device"))) // Manage in your side errors for init
```

### Text area

@TabNavigator {
    @Tab("Orange") {
        ![A text area component in light and dark modes with Orange theme](component_textArea_Orange)
    }
    @Tab("Orange Compact") {
        ![A text area component in light and dark modes with Orange Compact theme](component_textArea_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A text area component in light and dark modes with Sosh theme](component_textArea_Sosh)
    }
    @Tab("Wireframe") {
        ![A text area component in light and dark modes with Wireframe theme](component_textArea_Wireframe)
    }
}

The library provides ``OUDSTextArea`` for multiline text entry in forms such as comments, descriptions or messages.
The field grows from a minimum of visible lines up to maximum lines based on tokens associated to the theme, after which the content scrolls.
It supports labels, placeholders, helper text, a helper link and five statuses: enabled, loading, error, read-only and disabled.

```swift
// The text to display and edit
@State var text: String = ""

// Basic usage — label and text only
OUDSTextArea(label: "Comments", text: $text)

// With a placeholder shown when the field is empty
OUDSTextArea(label: "Comments", text: $text, placeholder: "Describe your issue in detail")

// With a helper text, an OUDSTextualContent: raw (string literal), localized or rich text
OUDSTextArea(label: "Comments",
             text: $text,
             helperText: .textual("Maximum 500 characters."))

OUDSTextArea(label: "Comments",
             text: $text,
             helperText: .textual(.rich(AttributedString(markdown: "Maximum **500** characters.")))) // Manage in your side errors for init

// With a maximum character count — remaining count rendered bold, error style when exceeded
OUDSTextArea(label: "Comments",
             text: $text,
             helperText: .charactersMaxCount(500))

// With a helper link
@Environment(\.openURL) private var openUrl

let helperLink = OUDSTextArea.Helperlink(text: "Learn more") {
    openUrl.callAsFunction(url)
}

OUDSTextArea(label: "Comments", text: $text, helperLink: helperLink)

// With error status — error message replaces the helper text
OUDSTextArea(label: "Comments",
             text: $text,
             status: .error(message: "This field cannot be empty."))

// The error message can also be localized or rich text
OUDSTextArea(label: "Comments",
             text: $text,
             status: .error(message: .rich(AttributedString(markdown: "This field **must be defined**.")))) // Manage in your side errors for init
```

### Text input

@TabNavigator {
    @Tab("Orange") {
        ![A text input component in light and dark modes with Orange theme](component_textInput_Orange)
    }
    @Tab("Orange Compact") {
        ![A text input component in light and dark modes with Orange Compact theme](component_textInput_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A text input component in light and dark modes with Sosh theme](component_textInput_Sosh)
    }
    @Tab("Wireframe") {
        ![A text input component in light and dark modes with Wireframe theme](component_textInput_Wireframe)
    }
}

The library provides useful components for forms like `OUDSTextInput` to let user write text data and be helped if needed.
Such components can have or not a leading icon or a trailing action with or without placeholders.

```swift
// The text to display and edit
@State var text: String = ""

// Empty text and no placeholder
OUDSTextInput(label: "Email", text: $text)

// Empty text with prefix and suffix
OUDSTextInput(label: "Email", text: $text, prefix: "Distance", suffix: "km")

// Add a leading icon for more context
OUDSTextInput(label: "Email", text: $text, placeholder: "firstName.lastName", suffix: "@orange.com",
              leadingImage: OUDSImage(asset: Image(systemName: "envelope")))

// Add a leading raw image (not tinted)
OUDSTextInput(label: "Brand", text: $text,
              leadingImage: OUDSImage(asset: Image("ic_brand"), renderingMode: .original))

// Add a trailing button for additional action
let trailingAction = OUDSTextInput.TrailingAction(image: OUDSImage(asset: Image("ic_cross")),
                                                   actionHint: "Delete") { text = "" }
OUDSTextInput(label: "Email", text: $text, trailingAction: trailingAction)

// Add a trailing button with raw image (not tinted)
let trailingActionRaw = OUDSTextInput.TrailingAction(image: OUDSImage(asset: Image("ic_brand"),
                                                                      renderingMode: .original),
                                                      actionHint: "Brand") { /* action */ }
OUDSTextInput(label: "Brand", text: $text, trailingAction: trailingActionRaw)

// With helper text
OUDSTextInput(label: "Email",
              text: $text,
              placeholder: "firstName.lastName",
              suffix: "@orange.com",
              helperText: "The email will be automatically completed with @orange.com")

// The helper text is an OUDSTextualContent: raw (string literal), localized or rich text
OUDSTextInput(label: "Email", text: $text, helperText: .localized("email_helper", bundle: Bundle.module))
OUDSTextInput(label: "Email",
              text: $text,
              helperText: .rich(AttributedString(markdown: "You should use your **corporate email**"))) // Manage in your side errors for init

// With an error message, also an OUDSTextualContent
OUDSTextInput(label: "Email", text: $text, status: .error(message: "Invalid email"))
OUDSTextInput(label: "Email",
              text: $text,
              status: .error(message: .rich(AttributedString(markdown: "This email is **not valid**")))) // Manage in your side errors for init

// With helper link
@Environment(\.openURL) private var openUrl

let helperLink = OUDSTextInput.HelperLink(text: "Helper Link") {
    openUrl.callAsFunction(url)
}

OUDSTextInput(label: "Label", text: $text, placeholder: "Placeholder", helperLink: helperLink)
```
