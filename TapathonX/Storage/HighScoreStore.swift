//
//  HighScoreStore.swift
//  TapathonX
//
//  Created by Rajas Kharkar on 6/18/26.
//


import Foundation

enum HighScoreStore {
    private static let prefix = "HighScore_"

    static func getHighScore(for seconds: Int) -> Int {
        UserDefaults.standard.integer(forKey: key(for: seconds))
    }

    static func saveHighScore(_ score: Int, for seconds: Int) {
        UserDefaults.standard.set(score, forKey: key(for: seconds))
    }

    private static func key(for seconds: Int) -> String {
        "\(prefix)\(seconds)"
    }
}