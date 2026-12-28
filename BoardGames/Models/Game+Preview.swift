//
//  Game+Preview.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import Foundation

nonisolated extension Game {
    /// Sample game for SwiftUI previews.
    static let preview = Game(
        id: 283155,
        collectionID: 135146845,
        name: "Calico",
        sortName: "Calico",
        imageURL: URL(string: "https://cf.geekdo-images.com/qGkU6XsF1448F_A4P8TY5Q__original/img/sm-qIkkIoKuYRUgkfP6kkXTm1QY=/0x0/filters:format(jpeg)/pic8124431.jpg")!,
        thumbnailURL: URL(string: "https://cf.geekdo-images.com/qGkU6XsF1448F_A4P8TY5Q__small/img/l5ODCWYHD8_1x-WFqf-TJZhXT38=/fit-in/200x150/filters:strip_icc()/pic8124431.jpg")!,
        minPlayers: 1,
        maxPlayers: 4,
        averageRating: 7.46751,
        numberOfPlays: 0,
        isOwned: false,
        isWishlisted: false,
        yearPublished: 2020,
        minPlayTime: 30,
        maxPlayTime: 45,
        userRating: nil,
        rank: 281
    )
}
