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
    private let cache = NSCache<NSString, UIImage>()
    /// Downloads in progress, so the same URL is never downloaded twice at once.
    private var running: [String: Task<UIImage, any Error>] = [:]
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    /// - Parameter maxPixelSize: the longest side of the result, in pixels.
    ///   Use it for large images to save memory; nil keeps the original size.
    func image(for url: URL, maxPixelSize: CGFloat? = nil) async throws -> UIImage {
        // The size is part of the key: a small and a large version are different images.
        let key = "\(url.absoluteString)|\(maxPixelSize ?? 0)"

        // 1. Already in memory.
        if let cached = cache.object(forKey: key as NSString) {
            return cached
        }

        // 2. Someone else is downloading it: wait for the same task.
        if let task = running[key] {
            return try await task.value
        }

        // 3. Start a download. The task is saved BEFORE `await`: while we wait,
        // the actor can run other calls (reentrancy), and they must find it.
        let session = session
        let task = Task { try await Self.download(url, maxPixelSize: maxPixelSize, session: session) }
        running[key] = task
        defer { running[key] = nil }

        let image = try await task.value
        cache.setObject(image, forKey: key as NSString)
        return image
    }

    /// `@concurrent`: downloads and decodes in the background.
    @concurrent
    private static func download(
        _ url: URL,
        maxPixelSize: CGFloat?,
        session: URLSession
    ) async throws -> UIImage {
        let (data, response) = try await session.data(from: url)

        guard (response as? HTTPURLResponse)?.statusCode == 200,
              let image = UIImage(data: data) else {
            throw URLError(.badServerResponse)
        }

        // The scale is 1 for downloaded images, so `size` is in pixels.
        let longestSide = max(image.size.width, image.size.height)
        if let maxPixelSize, longestSide > maxPixelSize {
            let ratio = maxPixelSize / longestSide
            let size = CGSize(width: image.size.width * ratio, height: image.size.height * ratio)
            return await image.byPreparingThumbnail(ofSize: size) ?? image
        }
        return await image.byPreparingForDisplay() ?? image
    }
}
