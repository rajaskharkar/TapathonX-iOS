import SwiftUI

struct TwoPlayerView: View {
    @State private var selectedSeconds = TimerOptions.values[0]
    @State private var topTapCount = 0
    @State private var bottomTapCount = 0
    @State private var secondsLeft = TimerOptions.values[0]
    @State private var countdownLeft = 3
    @State private var gameState: GameState = .ready

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.tapathonRed)
                .frame(height: 20)

            TapZone(
                text: twoPlayerZoneText(
                    gameState: gameState,
                    secondsLeft: secondsLeft,
                    countdownLeft: countdownLeft,
                    tapCount: topTapCount,
                    result: playerResult(
                        playerCount: topTapCount,
                        opponentCount: bottomTapCount
                    )
                ),
                onTap: {
                    guard gameState == .playing else { return }
                    topTapCount += 1
                }
            )
            .rotationEffect(.degrees(180))

            Rectangle()
                .fill(Color.tapathonRed)
                .frame(height: 2)

            TapZone(
                text: twoPlayerZoneText(
                    gameState: gameState,
                    secondsLeft: secondsLeft,
                    countdownLeft: countdownLeft,
                    tapCount: bottomTapCount,
                    result: playerResult(
                        playerCount: bottomTapCount,
                        opponentCount: topTapCount
                    )
                ),
                onTap: {
                    guard gameState == .playing else { return }
                    bottomTapCount += 1
                }
            )

            HStack(spacing: 12) {
                ModeButton(
                    text: twoPlayerButtonText,
                    enabled: gameState == .ready || gameState == .finished,
                    action: startCountdown
                )

                TimerMenu(
                    selectedSeconds: selectedSeconds,
                    enabled: gameState == .ready || gameState == .finished,
                    onSecondsSelected: { selectedSeconds = $0 }
                )
                .frame(width: 96)
            }
            .padding(16)
            .background(Color.tapathonRed)
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(gameState.locksBackNavigation)
        .onAppear {
            secondsLeft = selectedSeconds
        }
        .onChange(of: selectedSeconds) { newValue in
            if gameState == .ready || gameState == .finished {
                secondsLeft = newValue
            }
        }
        .task(id: gameState) {
            switch gameState {
            case .countdown:
                countdownLeft = 3

                while countdownLeft > 0 {
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                    guard !Task.isCancelled else { return }
                    countdownLeft -= 1
                }

                secondsLeft = selectedSeconds
                gameState = .playing

            case .playing:
                secondsLeft = selectedSeconds

                while secondsLeft > 0 {
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                    guard !Task.isCancelled else { return }
                    secondsLeft -= 1
                }

                gameState = .finished

            case .ready, .finished:
                return
            }
        }
    }

    private var twoPlayerButtonText: String {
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

    private func startCountdown() {
        topTapCount = 0
        bottomTapCount = 0
        countdownLeft = 3
        secondsLeft = selectedSeconds
        gameState = .countdown
    }
}
