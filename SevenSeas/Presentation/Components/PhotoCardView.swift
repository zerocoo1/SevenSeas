//
//  PhotoCardView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI
import NukeUI

struct PhotoCardView: View {
    let photo: Photo

    var body: some View {
        GeometryReader { geometry in
            LazyImage(url: photo.urls.regular) { state in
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
        .overlay(alignment: .bottom) {
            LinearGradient(
                colors: [.black.opacity(0.75), .clear],
                startPoint: .bottom,
                endPoint: .top
            )
            .frame(height: 140)
            .allowsHitTesting(false)
        }
        .overlay(alignment: .bottomLeading) {
            VStack(alignment: .leading, spacing: 4) {
                if let description = photo.description {
                    Text(description)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .lineLimit(2)
                }
                Text(photo.user.name)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
        }
        .overlay(alignment: .topTrailing) {
            if photo.isSponsored {
                Text("Sponsored")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(.black.opacity(0.55), in: Capsule())
                    .padding(12)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
