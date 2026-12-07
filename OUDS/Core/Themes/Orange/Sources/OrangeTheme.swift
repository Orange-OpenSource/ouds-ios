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

import Foundation
import OUDSThemesContract
import OUDSTokensSemantic

// swiftlint:disable function_body_length
// swiftlint:disable line_length

/// The Orange theme is the bsic, default, theme for any Orange products.
/// This is an override of the abstract `OUDSTheme` and **must be seen as the default theme for the OUDS library**.
/// It can override any properties from its superclass, and can be derived too.
///
/// # Usages
///
/// Any Orange products must use this theme. It provides core and Orange colors and any elements for sizings, spacings and dimensions for example.
/// The system font families are used; no *Helevetica* font family is embedded nor providd  by OUDS.
/// This theme also provides colors charts tokens.
///
/// The theme can be got through environment variable:
/// ```swift
///     @Environment(\.theme) var theme
/// ```
///
/// ## Integration
///
/// To use this theme, inject it to your view using `OUDSThemeableView` and get it through environment variable.
/// ```swift
///     @main
///     struct YourApp: App {
///         var body: some Scene {
///             WindowGroup {
///                 OUDSThemeableView(theme: OrangeTheme()) {
///                     // Your root view
///                 }
///             }
///         }
///     }
/// ```
///
/// ## Theme tuning
///
/// The theme can be customized a bit for more flexibility thanks to `Tuning` object.
/// You just need to give a predefined tuning configuration at theme init to build the one you need.
///
/// To apply the tuning:
///
/// ```swift
///     // Define your theme tuning
///     let tuning = Tuning(hasRoundedButtons: true,
///                         hasRoundedTextInputs: true,
///                         hasRoundedAlertMessages: true,
///                         hasRoundedProgressIndicators: true,
///                         hasRoundedListItems: true)
///
///     // Apply it to your theme
///     let theme = OrangeTheme(tuning: tuning)
///
///     // Or apply predefined tunings
///     let orangeFranceTheme = OrangeTheme(tuning: Tuning.OrangeFrance)
///     let orangeBusinessTheme = OrangeTheme(tuning: Tuning.OrangeBusiness)
///     let maxitTheme = OrangeTheme(tuning: Tuning.MaxIt)
/// ```
///
/// ## Typography
///
/// ### Helvetica Neue
///
/// The Orange brand strongly relies on the *Helvetica Neue* font family. Thus each Orange brand should, or must, use it.
/// For iOS the *Helvetica Neue* font family is available at system level, so it is not needed to get it through external assets.
/// By default an instance of `OrangeTheme` uses as font family the token `OrangeBrandFontRawTokens.familyBrandDefault`, which is today *Helvetica Neue*.
/// If you want to use another font family, you will have to send the suitable token or the suitable font family.
/// However, beware, iOS API relies also on the PostScript name of the font.
/// To be sure of the value to use, look at the font book of your device.
/// It is recommended to use the font raw tokens.
///
/// ```swift
///     // The following instanciations work
///     let orangeTheme = OrangeTheme()
///     let orangeTheme = OrangeTheme(fontFamily: OrangeBrandFontRawTokens.familyBrandDefault)
///     let orangeTheme = OrangeTheme(fontFamily: "HelveticaNeue") // Which is PostScript name of the font
///     let orangeTheme = OrangeTheme(fontFamily: "Helvetica Neue") // Which is font family nale
/// ```
///
/// ### Helvetica Neue Arabic
///
/// Because the *Helvetica Neue* font family does not manage arabic alphabet but latin one, it is possible apply another font family to the theme like the
/// *Helvetica Neue Arabic*. This font family assets can be retrieved through the [Orange Brand website (authentication needed)](https://brand.orange.com/en/brand-basics/typography).
/// PostScript name management has been implemented for this font family, thus the weight are managed and it is only needed to add the font assets to the project,
/// register them and define the font family name to use.
///
/// ```swift
///     let orangeTheme = OrangeTheme(family: "Helvetica Neue Arabic")
/// ```
///
/// ## Tokens loading
///
/// You can also use some tokens providers defined in your side, but they must match the same type as the one used on the themes (see `OUDSTheme`).
/// For example:
/// ```swift
///    // Use some already defined providers
///    let borders = OrangeThemeBorderSemanticTokensProvider()
///    let sizes = OrangeThemeSizeSemanticTokensProvider()
///    let spaces = OrangeThemeSpaceSemanticTokensProvider()
///
///    // For example, use your own provider of color semantic tokens
///    // It must inherit from OrangeThemeBorderSemanticTokensProvider (which is instance of AllColorSemanticTokensProvider) or directly implement AllColorSemanticTokensProvider
///    let colors = YourOwnColorSemanticTokensProvider()
///
///    // Some providers need other providers to use their tokens
///    let button = OrangeThemeButtonComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces)
///
///    // But you can also use the providers as they are without assigning semantic tokens providers
///    // and just use the default ones
///    let badge = OrangeThemeBadgeComponentTokensProvider()
///
///    // Define in the end your theme by overriding some providers.
///    // You can override all providers, or only some, or just keep the theme as is.
///    // However you should uses thhese providers in a dedicated Orange theme subclass for clarity reasons.
///    let yourOwnOrangeTheme = OrangeTheme(colors: colors, borders: borders, sizes: sizes, spaces: spaces, button: button, badge: badge)
/// ```
///
/// ## Tokens versions
///
/// - Core OUDS version: 1.12.0
/// - Core Orange version: 1.2.0
/// - Brand Orange version: 2.10.0
///
/// - Since: 0.8.0
open class OrangeTheme: OUDSTheme, @unchecked Sendable {

    /// The theme name ("Orange")
    public static let name = "Orange"

    // MARK: - Initializers

    /// Constructor of the Orange theme.
    /// It needs several tokens providers for semantic tokens and component tokens.
    /// If a nil token provider is given, the default version associated with the theme is used.
    ///
    /// - Parameters:
    ///    - borders: All semantic tokens of borders
    ///    - colors: All semantic tokens of colors
    ///    - colorModes: All semantic tokens of color modes
    ///    - colorsCharts: All semantic tokens of color charts
    ///    - colorsDecorative: All semantic tokens of color decorative
    ///    - effects: All semantic tokens of effects
    ///    - elevations: All semantic tokens of elevations
    ///    - fonts: All semantic tokens of fonts
    ///    - grids: All semantic tokens of grids
    ///    - opacities: All semantic tokens of opacity
    ///    - dimensions: All semantic tokens of dimensions
    ///    - sizes: All semantic tokens of sizes
    ///    - spaces: All semantic tokens of spaces
    ///    - accordion: All component tokens for accordion
    ///    - alert: All component tokens for alert
    ///    - alertMessage: All component tokens for alert message
    ///    - badge: All component tokens for badge
    ///    - bar: All component tokens for bar
    ///    - bulletList: All component tokens for bullet list
    ///    - button: All component tokens for button
    ///    - card: All component tokens for card
    ///    - categoricalTag: All components tokens for categorical tag
    ///    - checkbox: All component tokens for checkbox
    ///    - chip: All component tokens for chip
    ///    - containedTabs: All component tokens for contained tabs
    ///    - divider: All component tokens for divider
    ///    - icon: All component tokens for icon
    ///    - lineTabs: All component tokens for line tabs
    ///    - link: All component tokens for link
    ///    - listItem: All component tokens for list item
    ///    - pinCodeInput: All component tokens for pin code input
    ///    - progressIndicator: All component tokens for progress indicator
    ///    - quantityInput: All component tokens for quantity input
    ///    - radioButton: All component tokens for radio buttons
    ///    - selectInput: All component tokens for select input
    ///    - skeleton: All component tokens for skeleton
    ///    - switch: All component tokens for switch
    ///    - tag: All component tokens for tag
    ///    - inputTag: All component tokens for input tag
    ///    - textArea: All component tokens for text area
    ///    - textInput: All component tokens for text input
    ///    - toast: All component tokens for toast
    ///    - typography: All component tokens for typography
    ///    - resourcesBundle: The `Bundle` of the module containing assets to load like images
    ///    - name: A name to give for debug purposes to the theme, default set to "Orange"
    ///    - fontFamily: Set `nil` if system font to use, otherwise use the `FontFamilySemanticToken` you want to apply. Default set to `OrangeBrandFontRawTokens.familyBrandDefault`
    ///    - tuning: A set of configurations to tune a theme, by default `Tuning.OrangeFrance`
    override public init(borders: AllBorderSemanticTokensProvider? = nil,
                         colors: AllColorSemanticTokensProvider? = nil,
                         colorModes: AllColorModeSemanticTokensProvider? = nil,
                         colorsCharts: AllColorChartSemanticTokensProvider? = nil,
                         colorsDecorative: AllColorDecorativeSemanticTokensProvider? = nil,
                         effects: AllEffectSemanticTokensProvider? = nil,
                         elevations: AllElevationSemanticTokensProvider? = nil,
                         fonts: AllFontSemanticTokensProvider? = nil,
                         grids: AllGridSemanticTokensProvider? = nil,
                         opacities: AllOpacitySemanticTokensProvider? = nil,
                         dimensions: AllDimensionSemanticTokensProvider? = nil,
                         sizes: AllSizeSemanticTokensProvider? = nil,
                         spaces: AllSpaceSemanticTokensProvider? = nil,
                         accordion: AllAccordionComponentTokensProvider? = nil,
                         alert: AllAlertComponentTokensProvider? = nil,
                         alertMessage: AllAlertMessageComponentTokensProvider? = nil,
                         badge: AllBadgeComponentTokensProvider? = nil,
                         bar: AllBarComponentTokensProvider? = nil,
                         bulletList: AllBulletListComponentTokensProvider? = nil,
                         button: AllButtonComponentTokensProvider? = nil,
                         card: AllCardComponentTokensProvider? = nil,
                         categoricalTag: AllCategoricalTagComponentTokensProvider? = nil,
                         checkbox: AllCheckboxComponentTokensProvider? = nil,
                         chip: AllChipComponentTokensProvider? = nil,
                         containedTabs: AllContainedTabsComponentTokensProvider? = nil,
                         divider: AllDividerComponentTokensProvider? = nil,
                         icon: AllIconComponentTokensProvider? = nil,
                         lineTabs: AllLineTabsComponentTokensProvider? = nil,
                         link: AllLinkComponentTokensProvider? = nil,
                         listItem: AllListItemComponentTokensProvider? = nil,
                         pinCodeInput: AllPinCodeInputComponentTokensProvider? = nil,
                         progressIndicator: AllProgressIndicatorComponentTokensProvider? = nil,
                         quantityInput: AllQuantityInputComponentTokensProvider? = nil,
                         radioButton: AllRadioButtonComponentTokensProvider? = nil,
                         selectInput: AllSelectInputComponentTokensProvider? = nil,
                         skeleton: AllSkeletonComponentTokensProvider? = nil,
                         switch: AllSwitchComponentTokensProvider? = nil,
                         tag: AllTagComponentTokensProvider? = nil,
                         inputTag: AllInputTagComponentTokensProvider? = nil,
                         textArea: AllTextAreaComponentTokensProvider? = nil,
                         textInput: AllTextInputComponentTokensProvider? = nil,
                         toast: AllToastComponentTokensProvider? = nil,
                         typography: AllTypographyComponentTokensProvider? = nil,
                         resourcesBundle: Bundle = Bundle.OrangeTheme,
                         name: String = OrangeTheme.name,
                         fontFamily: FontFamilySemanticToken? = OrangeBrandFontRawTokens.familyBrandDefault,
                         tuning: Tuning = Tuning.OrangeFrance)
    {

        let borders = (borders ?? OrangeThemeBorderSemanticTokensProvider())
        let colors = (colors ?? OrangeThemeColorSemanticTokensProvider())
        let colorModes = (colorModes ?? OrangeThemeColorModeSemanticTokensProvider(colors: colors))
        let colorsCharts = (colorsCharts ?? OrangeThemeColorChartSemanticTokensProvider())
        let colorsDecorative = (colorsDecorative ?? OrangeThemeColorDecorativeSemanticTokensProvider())
        let effects = (effects ?? OrangeThemeEffectSemanticTokensProvider())
        let elevations = (elevations ?? OrangeThemeElevationSemanticTokensProvider())
        let fonts = (fonts ?? OrangeThemeFontSemanticTokensProvider())
        let grids = (grids ?? OrangeThemeGridSemanticTokensProvider())
        let opacities = (opacities ?? OrangeThemeOpacitySemanticTokensProvider())
        let dimensions = (dimensions ?? OrangeThemeDimensionSemanticTokensProvider())
        let sizes = (sizes ?? OrangeThemeSizeSemanticTokensProvider(dimensions: dimensions))
        let spaces = (spaces ?? OrangeThemeSpaceSemanticTokensProvider(dimensions: dimensions))

        let accordion = (accordion ?? OrangeThemeAccordionComponentTokensProvider(sizes: sizes, spaces: spaces))
        let alert = (alert ?? OrangeThemeAlertComponentTokensProvider(sizes: sizes, borders: borders, spaces: spaces))
        let alertMessage = (alertMessage ?? OrangeThemeAlertMessageComponentTokensProvider(borders: borders, spaces: spaces))
        let badge = (badge ?? OrangeThemeBadgeComponentTokensProvider(spaces: spaces, dimensions: dimensions))
        let bar = (bar ?? OrangeThemeBarComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, opacities: opacities, effects: effects))
        let button = (button ?? OrangeThemeButtonComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces))
        let bulletList = (bulletList ?? OrangeThemeBulletListComponentTokensProvider(spaces: spaces))
        let card = (card ?? OrangeThemeCardComponentTokensProvider(borders: borders, colors: colors))
        let categoricalTag = (categoricalTag ?? OrangeThemeCategoricalTagComponentTokensProvider(colors: colors))
        let checkbox = (checkbox ?? OrangeThemeCheckboxComponentTokensProvider(sizes: sizes, borders: borders))
        let chip = (chip ?? OrangeThemeChipComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces, dimensions: dimensions))
        let containedTabs = (containedTabs ?? OrangeThemeContainedTabsComponentTokensProvider(borders: borders, colors: colors, opacities: opacities, dimensions: dimensions, elevations: elevations, spaces: spaces))
        let divider = (divider ?? OrangeThemeDividerComponentTokensProvider(borders: borders))
        let icon = (icon ?? OrangeThemeIconComponentTokensProvider(colors: colors))
        let lineTabs = (lineTabs ?? OrangeThemeLineTabsComponentTokensProvider(borders: borders, colors: colors, opacities: opacities, dimensions: dimensions, spaces: spaces))
        let link = (link ?? OrangeThemeLinkComponentTokensProvider(sizes: sizes, colors: colors, spaces: spaces, dimensions: dimensions))
        let listItem = (listItem ?? OrangeThemeListItemComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces, opacities: opacities, dimensions: dimensions))
        let pinCodeInput = (pinCodeInput ?? OrangeThemePinCodeInputComponentTokensProvider(spaces: spaces, dimensions: dimensions))
        let progressIndicator = (progressIndicator ?? OrangeThemeProgressIndicatorComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces, dimensions: dimensions))
        let quantityInput = (quantityInput ?? OrangeThemeQuantityInputComponentTokensProvider(sizes: sizes, spaces: spaces))
        let radioButton = (radioButton ?? OrangeThemeRadioButtonComponentTokensProvider(sizes: sizes, borders: borders))
        let selectInput = (selectInput ?? OrangeThemeSelectInputComponentTokensProvider(dimensions: dimensions))
        let skeleton = (skeleton ?? OrangeThemeSkeletonComponentTokensProvider(colors: colors))
        let `switch` = (`switch` ?? OrangeThemeSwitchComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces, opacities: opacities, dimensions: dimensions))
        let tag = (tag ?? OrangeThemeTagComponentTokensProvider(sizes: sizes, borders: borders, spaces: spaces, dimensions: dimensions))
        let inputTag = (inputTag ?? OrangeThemeInputTagComponentTokensProvider(borders: borders, colors: colors))
        let textArea = (textArea ?? OrangeThemeTextAreaComponentTokensProvider(sizes: sizes, spaces: spaces))
        let textInput = (textInput ?? OrangeThemeTextInputComponentTokensProvider(sizes: sizes, borders: borders, colors: colors, spaces: spaces, dimensions: dimensions))
        let toast = (toast ?? OrangeThemeToastComponentTokensProvider(borders: borders, dimensions: dimensions, sizes: sizes))
        let typography = (typography ?? OrangeThemeTypographyComponentTokensProvider(spaces: spaces))

        super.init(borders: borders,
                   colors: colors,
                   colorModes: colorModes,
                   colorsCharts: colorsCharts,
                   colorsDecorative: colorsDecorative,
                   effects: effects,
                   elevations: elevations,
                   fonts: fonts,
                   grids: grids,
                   opacities: opacities,
                   dimensions: dimensions,
                   sizes: sizes,
                   spaces: spaces,
                   accordion: accordion,
                   alert: alert,
                   alertMessage: alertMessage,
                   badge: badge,
                   bar: bar,
                   bulletList: bulletList,
                   button: button,
                   card: card,
                   categoricalTag: categoricalTag,
                   checkbox: checkbox,
                   chip: chip,
                   containedTabs: containedTabs,
                   divider: divider,
                   icon: icon,
                   lineTabs: lineTabs,
                   link: link,
                   listItem: listItem,
                   pinCodeInput: pinCodeInput,
                   progressIndicator: progressIndicator,
                   quantityInput: quantityInput,
                   radioButton: radioButton,
                   selectInput: selectInput,
                   skeleton: skeleton,
                   switch: `switch`,
                   tag: tag,
                   inputTag: inputTag,
                   textArea: textArea,
                   textInput: textInput,
                   toast: toast,
                   typography: typography,
                   resourcesBundle: resourcesBundle,
                   name: name,
                   fontFamily: fontFamily,
                   tuning: tuning)
    }

    deinit {}
}

// swiftlint:enable function_body_length
// swiftlint:enable line_length
