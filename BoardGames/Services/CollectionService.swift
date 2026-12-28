//
//  CollectionService.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

/// Loads a user's game collection.
///
/// Returns ready-to-use models, so callers don't know where the data
/// comes from or its format (JSON in the mock, XML in the real BGG API).
nonisolated protocol CollectionService: Sendable {
    func collection(for username: String) async throws -> [Game]
}
