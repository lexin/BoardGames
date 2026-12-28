//
//  CollectionRepository.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

/// Gives the app access to the user's game collection.

nonisolated struct CollectionRepository: Sendable {
    private let service: any CollectionService

    init(service: any CollectionService) {
        self.service = service
    }

    /// Loads the collection sorted by name, ignoring leading articles.
    func loadCollection(for username: String) async throws -> [Game] {
        let games = try await service.collection(for: username)
        return games.sorted {
            $0.sortName.localizedStandardCompare($1.sortName) == .orderedAscending
        }
    }
}
