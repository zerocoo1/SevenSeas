//
//  SevenSeasApp.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI

@main
struct SevenSeasApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.photoFeedRepository, PhotoFeedRepository())
                .environment(\.sponsoredContentRepository, SponsoredContentRepository())
                .environment(\.photoStatisticsRepository, PhotoStatisticsRepository())
                .environment(\.userPhotosRepository, UserPhotosRepository())
        }
    }
}
