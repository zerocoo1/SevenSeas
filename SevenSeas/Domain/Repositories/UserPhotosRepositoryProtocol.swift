//
//  UserPhotosRepositoryProtocol.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

protocol UserPhotosRepositoryProtocol: Sendable {
    func fetchUserPhotos(username: String) async throws -> [Photo]
}
