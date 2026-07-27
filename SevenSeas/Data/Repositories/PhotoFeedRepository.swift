//
//  PhotoFeedRepository.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct PhotoFeedRepository: PhotoFeedRepositoryProtocol {
    private static let theme = "sailboat"

    private let client: UnsplashAPIClient

    init(client: UnsplashAPIClient = UnsplashAPIClient()) {
        self.client = client
    }

    func fetchPhotos(page: Int) async throws -> [Photo] {
        let query = [
            URLQueryItem(name: "query", value: Self.theme),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "per_page", value: "10")
        ]
        let response: SearchPhotosResponseDTO = try await client.get("/search/photos", query: query)
        return response.results.map { $0.toDomain() }
    }
}
