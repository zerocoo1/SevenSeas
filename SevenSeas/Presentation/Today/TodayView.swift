//
//  TodayView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI

struct TodayView: View {
    @State private var viewModel: TodayViewModel
    @State private var path = NavigationPath()
    @Environment(\.photoStatisticsRepository) private var statisticsRepository
    @Environment(\.userPhotosRepository) private var userPhotosRepository

    init(viewModel: TodayViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack(path: $path) {
            content
                .navigationTitle(String(localized: "Today"))
                .navigationBarTitleDisplayMode(.large)
                .toolbarBackground(.visible, for: .navigationBar)
                .task {
                    await viewModel.loadPhotosIfNeeded()
                }
                .navigationDestination(for: Photo.self) { photo in
                    DetailView(
                        viewModel: DetailViewModel(
                            photo: photo,
                            statisticsRepository: statisticsRepository,
                            userPhotosRepository: userPhotosRepository
                        ),
                        path: $path
                    )
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
        case .loaded:
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(viewModel.items) { item in
                        cardRow(for: item)
                    }
                }
                .padding()
            }
            .refreshable {
                await viewModel.refresh()
            }
        case .failed(let message):
            ContentUnavailableView(message, systemImage: "exclamationmark.triangle")
        }
    }

    private func cardRow(for item: FeedItem) -> some View {
        PhotoCardView(photo: item.photo)
            .contentShape(Rectangle())
            .onAppear {
                viewModel.didDisplay(item)
            }
            .onTapGesture {
                path.append(item.photo)
            }
    }
}

#Preview {
    TodayView(
        viewModel: TodayViewModel(
            feedRepository: PhotoFeedRepository(),
            sponsoredRepository: SponsoredContentRepository()
        )
    )
}
