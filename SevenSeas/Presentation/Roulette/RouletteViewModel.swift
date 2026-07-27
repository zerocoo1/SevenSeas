//
//  RouletteViewModel.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 28/07/2026.
//

import Foundation
import UIKit

@Observable
final class RouletteViewModel {
    enum State: Equatable {
        case loading
        case ready
        case failed(String)
    }

    private(set) var state: State = .loading
    private(set) var displayedPhoto: Photo?
    private(set) var winner: Photo?
    private(set) var isSpinning = false

    private let feedRepository: PhotoFeedRepositoryProtocol
    private var pool: [Photo] = []

    init(feedRepository: PhotoFeedRepositoryProtocol) {
        self.feedRepository = feedRepository
    }

    func loadPoolIfNeeded() async {
        guard pool.isEmpty else { return }
        state = .loading
        do {
            pool = try await feedRepository.fetchPhotos(page: 1)
            displayedPhoto = pool.first
            state = .ready
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func spin() async {
        guard !pool.isEmpty, !isSpinning else { return }
        isSpinning = true
        winner = nil

        let finalWinner = pool.randomElement()
        let totalTicks = 24

        let tickGenerator = UIImpactFeedbackGenerator(style: .light)
        tickGenerator.prepare()

        for tick in 0..<totalTicks {
            displayedPhoto = pool.randomElement()
            tickGenerator.impactOccurred()

            let progress = Double(tick) / Double(totalTicks)
            let delayNanoseconds = UInt64(40_000_000 + progress * progress * 260_000_000)
            try? await Task.sleep(nanoseconds: delayNanoseconds)
        }

        displayedPhoto = finalWinner
        winner = finalWinner
        isSpinning = false

        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}
