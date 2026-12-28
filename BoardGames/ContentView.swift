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
    var body: some View {
        NavigationStack {
            CollectionView(
                viewModel: CollectionViewModel(
                    repository: CollectionRepository(service: MockCollectionService()),
                    username: "lexinua"
                )
            )
        }
    }
}

#Preview {
    ContentView()
}
