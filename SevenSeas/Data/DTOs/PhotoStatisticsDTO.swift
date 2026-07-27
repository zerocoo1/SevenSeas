//
//  PhotoStatisticsDTO.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct PhotoStatisticsDTO: Decodable {
    let views: StatTotalDTO
    let downloads: StatTotalDTO
}

struct StatTotalDTO: Decodable {
    let total: Int
}

extension PhotoStatisticsDTO {
    func toDomain() -> PhotoStatistics {
        PhotoStatistics(views: views.total, downloads: downloads.total)
    }
}
