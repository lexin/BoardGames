//
//  CachedImage.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct CachedImage: View {
    private enum Phase {
        case loading
        case loaded(UIImage)
        case failed
    }

    private let url: URL
    private let maxPixelSize: CGFloat?
    private let loader: ImageLoader
    @State private var phase: Phase = .loading

    init(url: URL, maxPixelSize: CGFloat? = nil, loader: ImageLoader = .shared) {
        self.url = url
        self.maxPixelSize = maxPixelSize
        self.loader = loader
    }

    var body: some View {
        content
            // Runs again if the URL changes.
            .task(id: url) { await load() }
    }

    @ViewBuilder
    private var content: some View {
        switch phase {
        case .loading:
            Color.secondary.opacity(0.15)
        case .loaded(let image):
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
        case .failed:
            Image(systemName: "dice")
                .foregroundStyle(.secondary)
        }
    }

    private func load() async {
        do {
            let image = try await loader.image(for: url, maxPixelSize: maxPixelSize)
            // The row may be gone, or show another game by now.
            guard !Task.isCancelled else { return }
            phase = .loaded(image)
        } catch {
            guard !Task.isCancelled else { return }
            phase = .failed
        }
    }
}
