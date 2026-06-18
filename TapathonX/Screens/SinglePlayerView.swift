import SwiftUI

struct SinglePlayerView: View {
    @State private var selectedSeconds = TimerOptions.values[0]
    @State private var highScore = 0
    @State private var tapCount = 0
    @State private var secondsLeft = TimerOptions.values[0]
    @State private var gameState: GameState = .ready

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Text("High score: \(highScore)")
                    .foregroundStyle(.white)
                    .font(.headline)
                    .fontWeight(.bold)

                Spacer()

                TimerMenu(
                    selectedSeconds: selectedSeconds,
                    enabled: gameState != .playing,
                    onSecondsSelected: { selectedSeconds = $0 }
                )
                .frame(width: 96)
            }

            TapZone(
                text: singlePlayerZoneText(
                    gameState: gameState,
                    secondsLeft: secondsLeft,
                    tapCount: tapCount
                ),
                onTap: {
                    guard gameState == .playing else { return }
                    tapCount += 1
                }
            )

            ModeButton(
                text: singlePlayerButtonText,
                enabled: gameState != .playing,
                action: startGame
            )
        }
        .padding(16)
        .background(Color.tapathonRed)
        .navigationBarBackButtonHidden(gameState.locksBackNavigation)
        .onAppear {
            highScore = HighScoreStore.getHighScore(for: selectedSeconds)
            secondsLeft = selectedSeconds
        }
        .onChange(of: selectedSeconds) { newValue in
            highScore = HighScoreStore.getHighScore(for: newValue)

            if gameState == .ready || gameState == .finished {
                secondsLeft = newValue
            }
        }
        .task(id: gameState) {
            guard gameState == .playing else { return }

            secondsLeft = selectedSeconds

            while secondsLeft > 0 {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                guard !Task.isCancelled else { return }
                secondsLeft -= 1
            }

            gameState = .finished

            if tapCount > highScore {
                highScore = tapCount
                HighScoreStore.saveHighScore(tapCount, for: selectedSeconds)
            }
        }
    }

    private var singlePlayerButtonText: String {
        switch gameState {
        case .ready:
            return "Start"
        case .countdown:
            return "Get Ready..."
        case .playing:
            return "Go Go Go!"
        case .finished:
            return "Play Again"
        }
    }

    private func startGame() {
        tapCount = 0
        secondsLeft = selectedSeconds
        gameState = .playing
    }
}
