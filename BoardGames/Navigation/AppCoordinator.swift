//
//  AppCoordinator.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation
import Observation

/// Decides which screen opens next. Screens only report what the user did.
@Observable
final class AppCoordinator {
    /// NavigationStack follows this array. It also changes it itself
    /// when the user goes back, so it can't be `private(set)`.
    var path: [Route] = []

    func showDetails(of game: Game) {
        path.append(.gameDetails(game))
    }
}
