//
//  GameSortOrder.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

/// The ways to sort the collection. The cases appear in the menu in this order.
nonisolated enum GameSortOrder: CaseIterable, Identifiable {
    case name
    case dateAdded
    case year
    case rank

    var id: Self { self }

    var title: String {
        switch self {
        case .name: "Name"
        case .dateAdded: "Date Added"
        case .year: "Release Year"
        case .rank: "BGG Rank"
        }
    }

    func sort(_ games: [Game]) -> [Game] {
        games.sorted { first, second in
            switch self {
            case .name:
                Self.byName(first, second)
            case .dateAdded: // newest first
                first.collectionID > second.collectionID
            case .year: // newest first
                Self.compare(first, second, by: \.yearPublished, using: >)
            case .rank: // best first
                Self.compare(first, second, by: \.rank, using: <)
            }
        }
    }

    /// Uses `sortName`, so "The Mind" is under M.
    private static func byName(_ first: Game, _ second: Game) -> Bool {
        first.sortName.localizedStandardCompare(second.sortName) == .orderedAscending
    }

    /// Games without a value go last. Games with equal values are sorted by name.
    private static func compare(
        _ first: Game,
        _ second: Game,
        by value: (Game) -> Int?,
        using isBefore: (Int, Int) -> Bool
    ) -> Bool {
        switch (value(first), value(second)) {
        case let (a?, b?) where a != b: isBefore(a, b)
        case (_?, nil): true
        case (nil, _?): false
        default: byName(first, second)
        }
    }
}
