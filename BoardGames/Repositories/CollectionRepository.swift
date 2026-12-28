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

    /// The order isn't defined: the user chooses it on the screen.
    func loadCollection(for username: String) async throws -> [Game] {
        try await service.collection(for: username)
    }
}
