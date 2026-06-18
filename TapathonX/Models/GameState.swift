import Foundation

enum GameState {
    case ready
    case countdown
    case playing
    case finished

    var locksBackNavigation: Bool {
        self == .countdown || self == .playing
    }
}
