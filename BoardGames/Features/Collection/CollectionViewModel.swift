//
//  CollectionViewModel.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation
import Observation

/// Default MainActor.
@Observable
final class CollectionViewModel {

    enum State {
        case loading
        case loaded([Game])
        case empty
        case failed(message: String)
    }

    /// Only the view model changes the state; the view just reads it.
    private(set) var state: State = .loading

    /// Text from the search field. The view changes it through a binding.
    var searchText = ""

    /// Chosen in the sort menu, also through a binding.
    var sortOrder: GameSortOrder = .rank

    /// What the list shows: games that match the search text, in the chosen order.
    var visibleGames: [Game] {
        guard case .loaded(let games) = state else { return [] }

        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return sortOrder.sort(games) }

        return sortOrder.sort(games.filter { $0.name.localizedStandardContains(query) })
    }

    private let repository: CollectionRepository
    private let username: String

    init(repository: CollectionRepository, username: String) {
        self.repository = repository
        self.username = username
    }

    func loadIfNeeded() async {
        guard case .loading = state else { return }
        await load()
    }

    func load() async {
        state = .loading
        do {
            let games = try await repository.loadCollection(for: username)
            state = games.isEmpty ? .empty : .loaded(games)
        } catch is CancellationError {
            // The screen disappeared while loading. That's not an error to show.
        } catch {
            state = .failed(message: error.localizedDescription)
        }
    }
}
