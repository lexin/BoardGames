//
//  ContentView.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

/// Root view. Creates the objects by hand for now;
/// this moves to AppDependencies in the dependency injection step.
struct ContentView: View {
    @State private var coordinator = AppCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CollectionView(
                viewModel: CollectionViewModel(
                    repository: CollectionRepository(service: MockCollectionService()),
                    username: "lexinua"
                ),
                onSelect: { coordinator.showDetails(of: $0) }
            )
            .navigationDestination(for: Route.self) { route in
                destination(for: route)
            }
        }
    }

    @ViewBuilder
    private func destination(for route: Route) -> some View {
        switch route {
        case .gameDetails(let game):
            GameDetailsView(game: game)
        }
    }
}

#Preview {
    ContentView()
}
