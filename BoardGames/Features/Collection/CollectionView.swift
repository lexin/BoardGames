//
//  CollectionView.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct CollectionView: View {

    @State private var viewModel: CollectionViewModel

    init(viewModel: CollectionViewModel) {
        _viewModel = State(initialValue: viewModel)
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

        case .loaded(let games):
            List(games) { game in
                GameRow(game: game)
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
            )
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
