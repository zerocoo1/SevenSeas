//
//  DetailView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI
import NukeUI

struct DetailView: View {
    @State private var viewModel: DetailViewModel
    @Binding var path: NavigationPath

    init(viewModel: DetailViewModel, path: Binding<NavigationPath>) {
        self.viewModel = viewModel
        self._path = path
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                GeometryReader { geometry in
                    LazyImage(url: viewModel.photo.urls.full) { state in
                        if let image = state.image {
                            image.resizable().aspectRatio(contentMode: .fill)
                        } else {
                            Color.gray.opacity(0.2)
                        }
                    }
                    .frame(width: geometry.size.width, height: geometry.size.height)
                }
                .frame(maxWidth: .infinity, minHeight: 340, maxHeight: 340)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 20))

                if let description = viewModel.photo.description {
                    Text(description)
                        .font(.headline)
                }

                Text(viewModel.photo.user.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                statisticsSection

                if case .loaded(let userPhotos) = viewModel.userPhotosState, !userPhotos.isEmpty {
                    moreFromUserSection(userPhotos)
                }
            }
            .padding()
        }
        .navigationTitle(viewModel.photo.user.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadContent()
        }
    }

    @ViewBuilder
    private var statisticsSection: some View {
        switch viewModel.statisticsState {
        case .loading:
            ProgressView()
        case .loaded(let statistics):
            HStack(spacing: 24) {
                statisticItem(title: "Views", value: statistics.views)
                statisticItem(title: "Downloads", value: statistics.downloads)
                statisticItem(title: "Likes", value: viewModel.photo.likes)
            }
        case .failed:
            EmptyView()
        }
    }

    private func statisticItem(title: String, value: Int) -> some View {
        VStack {
            Text("\(value)")
                .font(.title3.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func moreFromUserSection(_ userPhotos: [Photo]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("More from \(viewModel.photo.user.name)")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(userPhotos) { relatedPhoto in
                        PhotoThumbnailView(photo: relatedPhoto)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(
            viewModel: DetailViewModel(
                photo: Photo(
                    id: "preview",
                    description: "White sailboat on calm water",
                    width: 3888,
                    height: 2592,
                    likes: 320,
                    urls: PhotoURLs(
                        thumb: URL(string: "https://images.unsplash.com/photo-1540946485063-a40da27545f8")!,
                        small: URL(string: "https://images.unsplash.com/photo-1540946485063-a40da27545f8")!,
                        regular: URL(string: "https://images.unsplash.com/photo-1540946485063-a40da27545f8")!,
                        full: URL(string: "https://images.unsplash.com/photo-1540946485063-a40da27545f8")!
                    ),
                    user: PhotoUser(id: "u1", username: "kristelhayes", name: "Kristel Hayes", profileImageURL: nil)
                ),
                statisticsRepository: PhotoStatisticsRepository(),
                userPhotosRepository: UserPhotosRepository()
            ),
            path: .constant(NavigationPath())
        )
    }
}
