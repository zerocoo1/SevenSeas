//
//  PhotoStatisticsRepository.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct PhotoStatisticsRepository: PhotoStatisticsRepositoryProtocol {
    private let client: UnsplashAPIClient

    init(client: UnsplashAPIClient = UnsplashAPIClient()) {
        self.client = client
    }

    func fetchStatistics(photoID: String) async throws -> PhotoStatistics {
        let dto: PhotoStatisticsDTO = try await client.get("/photos/\(photoID)/statistics")
        return dto.toDomain()
    }
}
