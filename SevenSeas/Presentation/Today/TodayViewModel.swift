//
//  TodayViewModel.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

@Observable
final class TodayViewModel {
    enum State {
        case loading
        case loaded
        case failed(String)
    }

    private(set) var state: State = .loading
    private(set) var items: [FeedItem] = []

    private let feedRepository: PhotoFeedRepositoryProtocol
    private let sponsoredRepository: SponsoredContentRepositoryProtocol
    private let initialSponsoredPoolSize: Int = SponsoredContentDefaults.initialPoolSize
    private let sponsoredFrequency: Int = SponsoredContentDefaults.defaultFrequency

    private var sponsoredPool: [Photo] = []
    private var regularPhotosSinceLastSponsored = 0
    private var sponsoredDue = true
    private var highestDisplayedItemID: FeedItem.ID?
    private var hasLoaded = false
    
    init(
        feedRepository: PhotoFeedRepositoryProtocol,
        sponsoredRepository: SponsoredContentRepositoryProtocol
    ) {
        self.feedRepository = feedRepository
        self.sponsoredRepository = sponsoredRepository
    }

    func loadPhotosIfNeeded() async {
        guard !hasLoaded else { return }
        hasLoaded = true
        await loadPhotos(showsLoadingIndicator: true)
    }

    func refresh() async {
        sponsoredPool = []
        regularPhotosSinceLastSponsored = 0
        sponsoredDue = true
        highestDisplayedItemID = nil
        await loadPhotos(showsLoadingIndicator: false)
    }

    private func loadPhotos(showsLoadingIndicator: Bool) async {
        if showsLoadingIndicator {
            state = .loading
        }

        Task { await fetchSponsoredPhotos(count: initialSponsoredPoolSize) }

        do {
            let photos = try await feedRepository.fetchPhotos(page: 1)
            items = photos.map { .photo($0) }
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func didDisplay(_ item: FeedItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        let previousHighestIndex = highestDisplayedItemID
            .flatMap { id in items.firstIndex(where: { $0.id == id }) } ?? -1
        guard index > previousHighestIndex else { return }
        highestDisplayedItemID = item.id

        if case .photo = item {
            regularPhotosSinceLastSponsored += 1
            if regularPhotosSinceLastSponsored >= sponsoredFrequency {
                sponsoredDue = true
            }
        }

        attemptInsertion()
    }

    private func attemptInsertion() {
        guard sponsoredDue, !sponsoredPool.isEmpty else { return }
        guard let highestID = highestDisplayedItemID,
              let highestIndex = items.firstIndex(where: { $0.id == highestID }) else { return }

        let sponsoredPhoto = sponsoredPool.removeFirst()
        let insertionIndex = min(highestIndex + 1, items.count)
        items.insert(.sponsored(sponsoredPhoto), at: insertionIndex)

        regularPhotosSinceLastSponsored = 0
        sponsoredDue = false

        if sponsoredPool.isEmpty {
            Task { await fetchSponsoredPhotos(count: 1) }
        }
    }

    private func fetchSponsoredPhotos(count: Int) async {
        await withTaskGroup(of: Photo?.self) { group in
            for _ in 0..<count {
                group.addTask { [sponsoredRepository] in
                    do {
                        return try await sponsoredRepository.fetchRandomPhoto()
                    } catch {
                        print("Sponsored photo fetch failed: \(error)")
                        return nil
                    }
                }
            }
            for await result in group {
                guard var photo = result else { continue }
                photo.isSponsored = true
                sponsoredPool.append(photo)
                attemptInsertion()
            }
        }
    }
}
