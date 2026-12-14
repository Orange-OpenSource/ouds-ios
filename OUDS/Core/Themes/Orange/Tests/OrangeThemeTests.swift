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

@testable import OUDSThemesContract
import OUDSThemesOrange
import Testing

/// Check if the theme has the default configuration and tokens providers with the expected types.
struct OrangeThemeTests {

    private var theme: OrangeTheme

    init() {
        theme = OrangeTheme()
    }

    // MARK: - Tests - Misc.

    @Test func themeName() throws {
        #expect(theme.name == "Orange")
    }

    // MARK: - Tests - Theme tuning

    @Test func defaultTuningOfOrangeTheme() throws {
        let tuning = theme.tuning
        #expect(tuning == Tuning.OrangeFrance)
    }

    // MARK: - Tests - Semantic tokens providers

    @Test func defaultBorderSemanticTokensProvider() throws {
        #expect(theme.borders is OrangeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultColorSemanticTokensProvider() throws {
        #expect(theme.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorModeSemanticTokensProvider() throws {
        let provider = try #require(theme.colorModes as? OrangeThemeColorModeSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorChartsSemanticTokensProvider() throws {
        #expect(theme.colorsCharts is OrangeThemeColorChartSemanticTokensProvider)
    }

    @Test func defaultColorDecorativeSemanticTokensProvider() throws {
        #expect(theme.colorsDecorative is OrangeThemeColorDecorativeSemanticTokensProvider)
    }

    @Test func defaultEffectemanticTokensProvider() throws {
        #expect(theme.effects is OrangeThemeEffectSemanticTokensProvider)
    }

    @Test func defaultElevationSemanticTokensProvider() throws {
        #expect(theme.elevations is OrangeThemeElevationSemanticTokensProvider)
    }

    @Test func defaultFontSemanticTokensProvider() throws {
        #expect(theme.fonts is OrangeThemeFontSemanticTokensProvider)
    }

    @Test func defaultGridSemanticTokensProvider() throws {
        #expect(theme.grids is OrangeThemeGridSemanticTokensProvider)
    }

    @Test func defaultOpacitySemanticTokensProvider() throws {
        #expect(theme.opacities is OrangeThemeOpacitySemanticTokensProvider)
    }

    @Test func defaultDimensionSemanticTokensProvider() throws {
        #expect(theme.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSizeSemanticTokensProvider() throws {
        let provider = try #require(theme.sizes as? OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSpaceSemanticTokensProvider() throws {
        let provider = try #require(theme.spaces as? OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    // MARK: - Tests - Component tokens providers

    @Test func defaultAccordionComponentTokensProvider() throws {
        let provider = try #require(theme.accordion as? OrangeThemeAccordionComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultAlertComponentTokensProvider() throws {
        let provider = try #require(theme.alert as? OrangeThemeAlertComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultBadgeComponentTokensProvider() throws {
        let provider = try #require(theme.badge as? OrangeThemeBadgeComponentTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultBarComponentTokensProvider() throws {
        let provider = try #require(theme.bar as? OrangeThemeBarComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeThemeOpacitySemanticTokensProvider)
        #expect(provider.effects is OrangeThemeEffectSemanticTokensProvider)
    }

    @Test func defaultBulletListComponentTokensProvider() throws {
        let provider = try #require(theme.bulletList as? OrangeThemeBulletListComponentTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultButtonComponentTokensProvider() throws {
        let provider = try #require(theme.button as? OrangeThemeButtonComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCardComponentTokensProvider() throws {
        let provider = try #require(theme.card as? OrangeThemeCardComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultCheckboxComponentTokensProvider() throws {
        let provider = try #require(theme.checkbox as? OrangeThemeCheckboxComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultChipComponentTokensProvider() throws {
        let provider = try #require(theme.chip as? OrangeThemeChipComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultContainedTabsComponentTokensProvider() throws {
        let provider = try #require(theme.containedTabs as? OrangeThemeContainedTabsComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
        #expect(provider.elevations is OrangeThemeElevationSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultDividerComponentTokensProvider() throws {
        let provider = try #require(theme.divider as? OrangeThemeDividerComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultIconComponentTokensProvider() throws {
        let provider = try #require(theme.icon as? OrangeThemeIconComponentTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultLineTabsComponentTokensProvider() throws {
        let provider = try #require(theme.lineTabs as? OrangeThemeLineTabsComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultLinkComponentTokensProvider() throws {
        let provider = try #require(theme.link as? OrangeThemeLinkComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultPinCodeInputComponentTokensProvider() throws {
        let provider = try #require(theme.pinCodeInput as? OrangeThemePinCodeInputComponentTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultProgressIndicatorComponentTokensProvider() throws {
        let provider = try #require(theme.progressIndicator as? OrangeThemeProgressIndicatorComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultQuantityInputComponentTokensProvider() throws {
        let provider = try #require(theme.quantityInput as? OrangeThemeQuantityInputComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultRadioButtonComponentTokensProvider() throws {
        let provider = try #require(theme.radioButton as? OrangeThemeRadioButtonComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
    }

    @Test func defaultSelectInputComponentTokensProvider() throws {
        let provider = try #require(theme.selectInput as? OrangeThemeSelectInputComponentTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSkeletonComponentTokensProvider() throws {
        let provider = try #require(theme.skeleton as? OrangeThemeSkeletonComponentTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultSwitchComponentTokensProvider() throws {
        let provider = try #require(theme.switch as? OrangeThemeSwitchComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is OrangeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTagComponentTokensProvider() throws {
        let provider = try #require(theme.tag as? OrangeThemeTagComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultInputTagComponentTokensProvider() throws {
        let provider = try #require(theme.inputTag as? OrangeThemeInputTagComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultTextAreaButtonComponentTokensProvider() throws {
        let provider = try #require(theme.textArea as? OrangeThemeTextAreaComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultTextInputComponentTokensProvider() throws {
        let provider = try #require(theme.textInput as? OrangeThemeTextInputComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTypographyComponentTokensProvider() throws {
        let provider = try #require(theme.typography as? OrangeThemeTypographyComponentTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultAlertMessageComponentTokensProvider() throws {
        let provider = try #require(theme.alertMessage as? OrangeThemeAlertMessageComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCategoricalTagComponentTokensProvider() throws {
        let provider = try #require(theme.categoricalTag as? OrangeThemeCategoricalTagComponentTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
    }

    @Test func defaultListItemComponentTokensProvider() throws {
        let provider = try #require(theme.listItem as? OrangeThemeListItemComponentTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is OrangeThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultToastComponentTokensProvider() throws {
        let provider = try #require(theme.toast as? OrangeThemeToastComponentTokensProvider)
        #expect(provider.borders is OrangeThemeBorderSemanticTokensProvider)
        #expect(provider.dimensions is OrangeThemeDimensionSemanticTokensProvider)
        #expect(provider.sizes is OrangeThemeSizeSemanticTokensProvider)
    }
}
