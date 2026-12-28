//
//  ImageLoader.swift
//  BoardGames
//
//  Created by Oleksii Romanko on 28.12.2026.
//

import UIKit

/// Downloads images and keeps them in memory.
actor ImageLoader {
    /// One loader for the whole app, so every screen shares the cache.
    static let shared = ImageLoader()

    /// NSCache frees memory by itself when the system runs low.
    private let cache = NSCache<NSURL, UIImage>()
    /// Downloads in progress, so the same URL is never downloaded twice at once.
    private var running: [URL: Task<UIImage, any Error>] = [:]
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func image(for url: URL) async throws -> UIImage {
        // 1. Already in memory.
        if let cached = cache.object(forKey: url as NSURL) {
            return cached
        }

        // 2. Someone else is downloading it: wait for the same task.
        if let task = running[url] {
            return try await task.value
        }

        // 3. Start a download. The task is saved BEFORE `await`: while we wait,
        // the actor can run other calls (reentrancy), and they must find it.
        let session = session
        let task = Task { try await Self.download(url, session: session) }
        running[url] = task
        defer { running[url] = nil }

        let image = try await task.value
        cache.setObject(image, forKey: url as NSURL)
        return image
    }

    /// `@concurrent`: downloads and decodes in the background.
    @concurrent
    private static func download(_ url: URL, session: URLSession) async throws -> UIImage {
        let (data, response) = try await session.data(from: url)

        guard (response as? HTTPURLResponse)?.statusCode == 200,
              let image = UIImage(data: data) else {
            throw URLError(.badServerResponse)
        }
        return await image.byPreparingForDisplay() ?? image
    }
}
