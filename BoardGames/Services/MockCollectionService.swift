//
//  MockCollectionService.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

/// Returns the collection saved in games.json instead of calling the network.
nonisolated struct MockCollectionService: CollectionService {
    /// Fake network delay, so the loading state is visible. Use `.zero` in tests.
    var delay: Duration = .seconds(1)

    /// The username is ignored: there is only one saved collection.
    func collection(for username: String) async throws -> [Game] {
        try await Task.sleep(for: delay)

        guard let url = Bundle.main.url(forResource: "games", withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile)
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([Game].self, from: data)
    }
}
