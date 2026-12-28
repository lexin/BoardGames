//
//  GameRow.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct GameRow: View {
    let game: Game

    var body: some View {
        HStack(spacing: 12) {
            CachedImage(url: game.thumbnailURL)
                .clipShape(.rect(cornerRadius: 4)) // before frame: rounds the image, not the box
                .frame(width: 56, height: 56)

            VStack(alignment: .leading, spacing: 4) {
                Text(game.name)
                    .font(.headline)

                if let year = game.yearPublished {
                    Text(year, format: .number.grouping(.never))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
