//
//  Game.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

/// One board game from the user's BGG collection.
///
/// `nonisolated` because the project isolates everything to MainActor by default,
/// and plain data should be usable from any actor.
nonisolated struct Game: Codable, Identifiable, Hashable, Sendable {
    let id: Int
    /// Id of the collection entry. Newer entries have bigger ids,
    /// so it tells us the order in which games were added.
    let collectionID: Int
    let name: String
    /// Name without the leading article: "The Mind" -> "Mind".
    let sortName: String
    let imageURL: URL
    let thumbnailURL: URL
    let minPlayers: Int
    let maxPlayers: Int
    let averageRating: Double
    let numberOfPlays: Int
    let isOwned: Bool
    let isWishlisted: Bool

    // BGG doesn't provide these for every game.
    let yearPublished: Int?
    let minPlayTime: Int?
    let maxPlayTime: Int?
    let userRating: Double?
    let rank: Int?
}
