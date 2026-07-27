//
//  UserPhotosRepository.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct UserPhotosRepository: UserPhotosRepositoryProtocol {
    private let client: UnsplashAPIClient

    init(client: UnsplashAPIClient = UnsplashAPIClient()) {
        self.client = client
    }

    func fetchUserPhotos(username: String) async throws -> [Photo] {
        let dtos: [PhotoDTO] = try await client.get("/users/\(username)/photos")
        return dtos.map { $0.toDomain() }
    }
}
