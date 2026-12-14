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

import OUDSThemesContract
@testable import OUDSThemesWhiteLabel
@testable import OUDSThemesWireframe
import Testing

// swiftlint:disable type_body_length

/// Check if the theme has the default configuration and tokens providers with the expected types.
struct WhiteLabelTests {

    private var theme: WhiteLabelTheme

    init() {
        theme = WhiteLabelTheme()
    }

    // MARK: - Tests - Misc.

    @Test func themeName() throws {
        #expect(theme.name == "WhiteLabel")
    }

    // MARK: - Tests - Theme tuning

    @Test func defaultTuningOfWhiteLabelTheme() {
        let tuning = theme.tuning
        #expect(tuning == Tuning.Wireframe)
    }

    // MARK: - Tests - Font family

    @Test func defaultFontFamilyOfWhiteLabelTheme() {
        let fontFamily = theme.fontFamily
        #expect(fontFamily?.isEmpty ?? true)
    }

    // MARK: - Tests - Custom White Label theme

    @Test func customWhiteLabelTheme() {

        // Given
        let customBorders: AllBorderSemanticTokensProvider = WhiteLabelThemeBorderSemanticTokensProvider()
        let customColors: AllColorSemanticTokensProvider = WhiteLabelThemeColorSemanticTokensProvider()
        let customName = "Test-Name"
        let customFontFamily = "Test-Font-Family"

        // When
        let customWhiteLabelTheme = WhiteLabelTheme(borders: customBorders,
                                                    colors: customColors,
                                                    name: customName,
                                                    fontFamily: customFontFamily)

        // Then
        #expect(customWhiteLabelTheme.borders is WhiteLabelThemeBorderSemanticTokensProvider)
        #expect(customWhiteLabelTheme.colors is WhiteLabelThemeColorSemanticTokensProvider)
        #expect(customWhiteLabelTheme.colorsCharts == nil)
        #expect(customWhiteLabelTheme.colorsDecorative == nil)
        #expect(customWhiteLabelTheme.name == customName)
        #expect(customWhiteLabelTheme.fontFamily == customFontFamily)
    }

    // MARK: - Tests - Semantic tokens providers

    @Test func defaultBorderSemanticTokensProvider() {
        #expect(theme.borders is WireframeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultColorSemanticTokensProvider() {
        #expect(theme.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorModeSemanticTokensProvider() throws {
        let provider = try #require(theme.colorModes as? WireframeThemeColorModeSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorChartsSemanticTokensProvider() {
        #expect(theme.colorsCharts == nil)
    }

    @Test func defaultColorDecorativeSemanticTokensProvider() {
        #expect(theme.colorsDecorative == nil)
    }

    @Test func defaultEffectSemanticTokensProvider() {
        #expect(theme.effects is WireframeThemeEffectSemanticTokensProvider)
    }

    @Test func defaultElevationSemanticTokensProvider() {
        #expect(theme.elevations is WireframeThemeElevationSemanticTokensProvider)
    }

    @Test func defaultFontSemanticTokensProvider() {
        #expect(theme.fonts is WhiteLabelThemeFontSemanticTokensProvider)
    }

    @Test func defaultGridSemanticTokensProvider() {
        #expect(theme.grids is WireframeThemeGridSemanticTokensProvider)
    }

    @Test func defaultOpacitySemanticTokensProvider() {
        #expect(theme.opacities is WireframeThemeOpacitySemanticTokensProvider)
    }

    @Test func defaultDimensionSemanticTokensProvider() {
        #expect(theme.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSizeSemanticTokensProvider() throws {
        let provider = try #require(theme.sizes as? WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSpaceSemanticTokensProvider() throws {
        let provider = try #require(theme.spaces as? WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    // MARK: - Tests - Component tokens providers

    @Test func defaultAccordionComponentTokensProvider() throws {
        let provider = try #require(theme.accordion as? WireframeThemeAccordionComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultAlertComponentTokensProvider() throws {
        let provider = try #require(theme.alert as? WireframeThemeAlertComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultBadgeComponentTokensProvider() throws {
        let provider = try #require(theme.badge as? WireframeThemeBadgeComponentTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultBarComponentTokensProvider() throws {
        let provider = try #require(theme.bar as? WireframeThemeBarComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is WireframeThemeOpacitySemanticTokensProvider)
        #expect(provider.effects is WireframeThemeEffectSemanticTokensProvider)
    }

    @Test func defaultBulletListComponentTokensProvider() throws {
        let provider = try #require(theme.bulletList as? WireframeThemeBulletListComponentTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultButtonComponentTokensProvider() throws {
        let provider = try #require(theme.button as? WireframeThemeButtonComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCardComponentTokensProvider() throws {
        let provider = try #require(theme.card as? WireframeThemeCardComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultCheckboxComponentTokensProvider() throws {
        let provider = try #require(theme.checkbox as? WireframeThemeCheckboxComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultChipComponentTokensProvider() throws {
        let provider = try #require(theme.chip as? WireframeThemeChipComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultContainedTabsComponentTokensProvider() throws {
        let provider = try #require(theme.containedTabs as? WireframeThemeContainedTabsComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is WireframeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
        #expect(provider.elevations is WireframeThemeElevationSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultDividerComponentTokensProvider() throws {
        let provider = try #require(theme.divider as? WireframeThemeDividerComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultListItemComponentTokensProvider() throws {
        let provider = try #require(theme.listItem as? WireframeThemeListItemComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is WireframeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultIconComponentTokensProvider() throws {
        let provider = try #require(theme.icon as? WireframeThemeIconComponentTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultLineTabsComponentTokensProvider() throws {
        let provider = try #require(theme.lineTabs as? WireframeThemeLineTabsComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is WireframeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultLinkComponentTokensProvider() throws {
        let provider = try #require(theme.link as? WireframeThemeLinkComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultPinCodeInputComponentTokensProvider() throws {
        let provider = try #require(theme.pinCodeInput as? WireframeThemePinCodeInputComponentTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultProgressIndicatorComponentTokensProvider() throws {
        let provider = try #require(theme.progressIndicator as? WireframeThemeProgressIndicatorComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultQuantityInputComponentTokensProvider() throws {
        let provider = try #require(theme.quantityInput as? WireframeThemeQuantityInputComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultRadioButtonComponentTokensProvider() throws {
        let provider = try #require(theme.radioButton as? WireframeThemeRadioButtonComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultSelectInputComponentTokensProvider() throws {
        let provider = try #require(theme.selectInput as? WireframeThemeSelectInputComponentTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSkeletonComponentTokensProvider() throws {
        let provider = try #require(theme.skeleton as? WireframeThemeSkeletonComponentTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultSwitchComponentTokensProvider() throws {
        let provider = try #require(theme.switch as? WireframeThemeSwitchComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is WireframeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTagComponentTokensProvider() throws {
        let provider = try #require(theme.tag as? WireframeThemeTagComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultInputTagComponentTokensProvider() throws {
        let provider = try #require(theme.inputTag as? WireframeThemeInputTagComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultTextAreaButtonComponentTokensProvider() throws {
        let provider = try #require(theme.textArea as? WireframeThemeTextAreaComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultTextInputComponentTokensProvider() throws {
        let provider = try #require(theme.textInput as? WireframeThemeTextInputComponentTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTypographyComponentTokensProvider() throws {
        let provider = try #require(theme.typography as? WireframeThemeTypographyComponentTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultAlertMessageComponentTokensProvider() throws {
        let provider = try #require(theme.alertMessage as? WireframeThemeAlertMessageComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is WireframeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCategoricalTagComponentTokensProvider() throws {
        let provider = try #require(theme.categoricalTag as? WireframeThemeCategoricalTagComponentTokensProvider)
        #expect(provider.colors is WireframeThemeColorSemanticTokensProvider)
    }

    @Test func defaultToastComponentTokensProvider() throws {
        let provider = try #require(theme.toast as? WireframeThemeToastComponentTokensProvider)
        #expect(provider.borders is WireframeThemeBorderSemanticTokensProvider)
        #expect(provider.dimensions is WireframeThemeDimensionSemanticTokensProvider)
        #expect(provider.sizes is WireframeThemeSizeSemanticTokensProvider)
    }
}

// swiftlint:enable type_body_length
