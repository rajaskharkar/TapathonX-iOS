import Foundation

func singlePlayerZoneText(
    gameState: GameState,
    secondsLeft: Int,
    tapCount: Int
) -> String {
    switch gameState {
    case .ready:
        return "Tap Zone"
    case .countdown, .playing:
        return "Tap now!\nTime left: \(secondsLeft)\nTap count: \(tapCount)"
    case .finished:
        return "Time Up!\nTapathon score: \(tapCount)"
    }
}

func twoPlayerZoneText(
    gameState: GameState,
    secondsLeft: Int,
    countdownLeft: Int,
    tapCount: Int,
    result: PlayerResult
) -> String {
    switch gameState {
    case .ready:
        return "Tap Zone"
    case .countdown:
        return "Get Ready...\n\n\(countdownLeft)"
    case .playing:
        return "Tap now!\nTime left: \(secondsLeft)\nTap count: \(tapCount)"
    case .finished:
        switch result {
        case .win:
            return "You Won!\nTap count: \(tapCount)"
        case .loss:
            return "You Lost!\nTap count: \(tapCount)"
        case .draw:
            return "It's a Draw!\nTap count: \(tapCount)"
        }
    }
}

func playerResult(playerCount: Int, opponentCount: Int) -> PlayerResult {
    if playerCount > opponentCount {
        return .win
    } else if playerCount < opponentCount {
        return .loss
    } else {
        return .draw
    }
}
