//
//  GameDetailsView.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                CachedImage(url: game.imageURL, maxPixelSize: 1200)
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)

                Text(game.name)
                    .font(.title.bold())

                info
            }
            .padding()
        }
        .navigationTitle(game.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    /// Rows with missing values are not shown at all.
    private var info: some View {
        VStack(spacing: 12) {
            if let year = game.yearPublished {
                LabeledContent("Year", value: String(year))
            }
            LabeledContent("Players", value: game.playersText)
            if let playTime = game.playTimeText {
                LabeledContent("Play time", value: playTime)
            }
            LabeledContent(
                "Average rating",
                value: game.averageRating.formatted(.number.precision(.fractionLength(1)))
            )
            if let rating = game.userRating {
                LabeledContent("Your rating", value: rating.formatted())
            }
            if let rank = game.rank {
                LabeledContent("BGG rank", value: "#\(rank)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        GameDetailsView(game: .preview)
    }
}
