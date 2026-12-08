import OUDSSwiftUI
import SwiftUI

struct Navigation: View {

    @Environment(\.theme) private var theme
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: theme.spaces.fixedNone) {
            OUDSLink(text: "Link", indicator: .next) {}
            OUDSLink(text: "Link", indicator: .previous) {}
            OUDSLink(text: "Read OUDS Documentation") {
                openURL(URL(string: "https://unified-design-system.orange.com")!)
            }
        }
    }
}

#Preview {
    ScrollView {
        Navigation().orangePreview()
    }
}
