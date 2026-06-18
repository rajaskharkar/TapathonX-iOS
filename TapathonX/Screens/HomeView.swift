import SwiftUI

struct HomeView: View {
    let onSinglePlayerTap: () -> Void
    let onTwoPlayerTap: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Spacer(minLength: 40)

                Image("tap_candy")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 240, height: 240)
                    .accessibilityHidden(true)

                VStack(spacing: 16) {
                    ModeButton(text: "1 Player", action: onSinglePlayerTap)
                    ModeButton(text: "2 Players", action: onTwoPlayerTap)
                }

                Spacer(minLength: 40)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 24)
            .padding(.vertical, 32)
        }
        .background(Color.tapathonBackground)
    }
}
