//
//  CollectionView.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct CollectionView: View {

    @State private var viewModel: CollectionViewModel

    /// The view reports the tap; the coordinator decides what opens.
    private let onSelect: (Game) -> Void

    init(viewModel: CollectionViewModel, onSelect: @escaping (Game) -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onSelect = onSelect
    }

    var body: some View {
        content
            .navigationTitle("My Games")
            .task { await viewModel.loadIfNeeded() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading games…")

        case .loaded:
            let games = viewModel.visibleGames

            List(games) { game in
                Button {
                    onSelect(game)
                } label: {
                    GameRow(game: game)
                }
                .tint(.primary) // otherwise the text is blue, like a link
            }
            // An overlay keeps the List, and its search field, on screen.
            .overlay {
                if games.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Search games")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) { sortMenu }
            }

        case .empty:
            ContentUnavailableView(
                "No Games Yet",
                systemImage: "dice",
                description: Text("Games you add on BoardGameGeek will appear here.")
            )

        case .failed(let message):
            ContentUnavailableView {
                Label("Couldn't Load Games", systemImage: "exclamationmark.triangle")
            } description: {
                Text(message)
            } actions: {
                Button("Try Again") {
                    Task { await viewModel.load() }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
}

private extension CollectionView {
    /// A Picker inside a Menu shows a checkmark next to the selected option.
    var sortMenu: some View {
        Menu("Sort", systemImage: "arrow.up.arrow.down") {
            Picker("Sort by", selection: $viewModel.sortOrder) {
                ForEach(GameSortOrder.allCases) { order in
                    Text(order.title).tag(order)
                }
            }
        }
    }
}

// MARK: - Previews

/// Returns a fixed result, so every state can be seen in the previews.
private nonisolated struct PreviewService: CollectionService {
    let result: Result<[Game], URLError>

    func collection(for username: String) async throws -> [Game] {
        try result.get()
    }
}

private func makeCollectionPreview(_ service: any CollectionService) -> some View {
    NavigationStack {
        CollectionView(
            viewModel: CollectionViewModel(
                repository: CollectionRepository(service: service),
                username: "preview"
            ),
            onSelect: { _ in }
        )
    }
}

#Preview("Loaded") {
    makeCollectionPreview(MockCollectionService())
}

#Preview("Empty") {
    makeCollectionPreview(PreviewService(result: .success([])))
}

#Preview("Error") {
    makeCollectionPreview(PreviewService(result: .failure(URLError(.notConnectedToInternet))))
}
