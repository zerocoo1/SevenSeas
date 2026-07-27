//
//  DetailViewModel.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

@Observable
final class DetailViewModel {
    enum StatisticsState {
        case loading
        case loaded(PhotoStatistics)
        case failed(String)
    }

    enum UserPhotosState {
        case loading
        case loaded([Photo])
        case failed(String)
    }

    let photo: Photo
    private(set) var statisticsState: StatisticsState = .loading
    private(set) var userPhotosState: UserPhotosState = .loading

    private let statisticsRepository: PhotoStatisticsRepositoryProtocol
    private let userPhotosRepository: UserPhotosRepositoryProtocol

    init(
        photo: Photo,
        statisticsRepository: PhotoStatisticsRepositoryProtocol,
        userPhotosRepository: UserPhotosRepositoryProtocol
    ) {
        self.photo = photo
        self.statisticsRepository = statisticsRepository
        self.userPhotosRepository = userPhotosRepository
    }

    func loadContent() async {
        async let statistics: () = loadStatistics()
        async let userPhotos: () = loadUserPhotos()
        _ = await (statistics, userPhotos)
    }

    private func loadStatistics() async {
        do {
            let statistics = try await statisticsRepository.fetchStatistics(photoID: photo.id)
            statisticsState = .loaded(statistics)
        } catch {
            statisticsState = .failed(error.localizedDescription)
        }
    }

    private func loadUserPhotos() async {
        do {
            let photos = try await userPhotosRepository.fetchUserPhotos(username: photo.user.username)
            userPhotosState = .loaded(photos.filter { $0.id != photo.id })
        } catch {
            userPhotosState = .failed(error.localizedDescription)
        }
    }
}
