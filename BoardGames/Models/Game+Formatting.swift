//
//  Game+Formatting.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

nonisolated extension Game {
    /// "2" or "2–4".
    var playersText: String {
        minPlayers == maxPlayers ? "\(minPlayers)" : "\(minPlayers)–\(maxPlayers)"
    }

    /// "30 min" or "30–45 min"; nil when BGG doesn't know the time.
    var playTimeText: String? {
        guard let minPlayTime, let maxPlayTime, maxPlayTime > 0 else { return nil }
        return minPlayTime == maxPlayTime
            ? "\(maxPlayTime) min"
            : "\(minPlayTime)–\(maxPlayTime) min"
    }
}
