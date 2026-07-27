//
//  SponsoredContentRepositoryProtocol.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

protocol SponsoredContentRepositoryProtocol: Sendable {
    func fetchRandomPhoto() async throws -> Photo
}
