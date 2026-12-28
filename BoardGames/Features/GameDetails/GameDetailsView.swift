//
//  GameDetailsView.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game

    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var body: some View {
        GeometryReader { geometry in
            let isWide = usesWideLayout(geometry.size.width)
            // AnyLayout keeps the same views when the layout changes,
            // so the cover isn't reloaded when the device is folded or rotated.
            let layout = isWide
                ? AnyLayout(HStackLayout(alignment: .top, spacing: 32))
                : AnyLayout(VStackLayout(alignment: .leading, spacing: 20))

            ScrollView {
                layout {
                    CachedImage(url: game.imageURL, maxPixelSize: 1200)
                        .frame(maxWidth: .infinity)
                        .frame(height: isWide ? 480 : 280, alignment: isWide ? .top : .center)

                    VStack(alignment: .leading, spacing: 20) {
                        Text(game.name)
                            .font(.title.bold())

                        info
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(isWide ? 32 : 16)
            }
        }
        .navigationTitle(game.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    /// Wide: iPad and unfolded iPhone Duo in landscape.
    /// The height check excludes ordinary iPhones in landscape: they are wide, but too low.
    private func usesWideLayout(_ width: CGFloat) -> Bool {
        width >= 700 && verticalSizeClass == .regular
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

#Preview("Wide", traits: .fixedLayout(width: 951, height: 669)) {
    NavigationStack {
        GameDetailsView(game: .preview)
    }
    .environment(\.verticalSizeClass, .regular)
}
