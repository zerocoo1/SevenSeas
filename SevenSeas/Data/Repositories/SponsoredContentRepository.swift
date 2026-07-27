//
//  SponsoredContentRepository.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct SponsoredContentRepository: SponsoredContentRepositoryProtocol {
    private let client: UnsplashAPIClient

    init(client: UnsplashAPIClient = UnsplashAPIClient()) {
        self.client = client
    }

    func fetchRandomPhoto() async throws -> Photo {
        let dto: PhotoDTO = try await client.get("/photos/random")
        return dto.toDomain()
    }
}
