//
//  EnvironmentValues.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI

private struct PhotoFeedRepositoryKey: EnvironmentKey {
    static let defaultValue: PhotoFeedRepositoryProtocol = PhotoFeedRepository()
}

private struct SponsoredContentRepositoryKey: EnvironmentKey {
    static let defaultValue: SponsoredContentRepositoryProtocol = SponsoredContentRepository()
}

private struct PhotoStatisticsRepositoryKey: EnvironmentKey {
    static let defaultValue: PhotoStatisticsRepositoryProtocol = PhotoStatisticsRepository()
}

private struct UserPhotosRepositoryKey: EnvironmentKey {
    static let defaultValue: UserPhotosRepositoryProtocol = UserPhotosRepository()
}

extension EnvironmentValues {
    var photoFeedRepository: PhotoFeedRepositoryProtocol {
        get { self[PhotoFeedRepositoryKey.self] }
        set { self[PhotoFeedRepositoryKey.self] = newValue }
    }

    var sponsoredContentRepository: SponsoredContentRepositoryProtocol {
        get { self[SponsoredContentRepositoryKey.self] }
        set { self[SponsoredContentRepositoryKey.self] = newValue }
    }

    var photoStatisticsRepository: PhotoStatisticsRepositoryProtocol {
        get { self[PhotoStatisticsRepositoryKey.self] }
        set { self[PhotoStatisticsRepositoryKey.self] = newValue }
    }

    var userPhotosRepository: UserPhotosRepositoryProtocol {
        get { self[UserPhotosRepositoryKey.self] }
        set { self[UserPhotosRepositoryKey.self] = newValue }
    }
}
