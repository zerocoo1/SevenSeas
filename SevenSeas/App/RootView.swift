//
//  RootView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI

struct RootView: View {
    @State var selectedTab: Tab = .today
    @Environment(\.photoFeedRepository) private var feedRepository
    @Environment(\.sponsoredContentRepository) private var sponsoredRepository

    var body: some View {
        TabView(selection: $selectedTab) {
            TodayView(
                viewModel: TodayViewModel(
                    feedRepository: feedRepository,
                    sponsoredRepository: sponsoredRepository
                )
            )
            .tabItem {
                Label(String(localized: "Today"), systemImage: "house")
            }
            .tag(Tab.today)
            
            RouletteView(
                viewModel: RouletteViewModel(feedRepository: feedRepository)
            )
            .tabItem {
                Label(String(localized: "Roulette"), systemImage: "dice.fill")
            }
            .tag(Tab.roulette)
        }
    }
}

enum Tab {
    case today
    case roulette
}

#Preview {
    RootView()
}
