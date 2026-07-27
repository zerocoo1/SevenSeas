//
//  RouletteView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 28/07/2026.
//

import SwiftUI
import NukeUI

struct RouletteView: View {
    @State private var viewModel: RouletteViewModel

    init(viewModel: RouletteViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                photoWindow

                winnerCaption

                Spacer()

                spinButton
            }
            .padding()
            .navigationTitle("Roulette")
            .task {
                await viewModel.loadPoolIfNeeded()
            }
        }
    }

    @ViewBuilder
    private var photoWindow: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.gray.opacity(0.15))

            if let photo = viewModel.displayedPhoto {
                LazyImage(url: photo.urls.regular) { state in
                    if let image = state.image {
                        image.resizable().aspectRatio(contentMode: .fill)
                    } else {
                        Color.gray.opacity(0.2)
                    }
                }
                .frame(width: 280, height: 280)
                .clipped()
            } else if viewModel.state == .loading {
                ProgressView()
            }
        }
        .frame(width: 280, height: 280)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.accentColor, lineWidth: viewModel.isSpinning ? 4 : 2)
        )
    }

    private var winnerCaption: some View {
        VStack(spacing: 4) {
            if let winner = viewModel.winner {
                if let description = winner.description {
                    Text(description)
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                }
                Text(winner.user.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 280, height: 70)
        .animation(.easeInOut(duration: 0.2), value: viewModel.winner)
    }

    private var spinButton: some View {
        Button {
            Task { await viewModel.spin() }
        } label: {
            Label(viewModel.isSpinning ? "Spinning..." : "Spin", systemImage: "dice.fill")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
        }
        .buttonStyle(.borderedProminent)
        .disabled(viewModel.isSpinning || viewModel.state != .ready)
        .padding(.horizontal)
    }
}

#Preview {
    RouletteView(viewModel: RouletteViewModel(feedRepository: PhotoFeedRepository()))
}
