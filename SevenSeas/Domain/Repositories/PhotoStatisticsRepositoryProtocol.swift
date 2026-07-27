//
//  PhotoStatisticsRepositoryProtocol.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

protocol PhotoStatisticsRepositoryProtocol: Sendable {
    func fetchStatistics(photoID: String) async throws -> PhotoStatistics
}
