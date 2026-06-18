import SwiftUI

struct TapathonRootView: View {
    @State private var path: [TapathonRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(
                onSinglePlayerTap: {
                    path = [.singlePlayer]
                },
                onTwoPlayerTap: {
                    path = [.twoPlayer]
                }
            )
            .navigationTitle("Tapathon")
            .navigationBarTitleDisplayMode(.inline)
            .tapathonNavigationBar()
            .navigationDestination(for: TapathonRoute.self) { route in
                switch route {
                case .singlePlayer:
                    SinglePlayerView()
                        .navigationTitle("1 Player")
                        .navigationBarTitleDisplayMode(.inline)
                        .tapathonNavigationBar()

                case .twoPlayer:
                    TwoPlayerView()
                        .navigationTitle("2 Players")
                        .navigationBarTitleDisplayMode(.inline)
                        .tapathonNavigationBar()
                }
            }
        }
    }
}

