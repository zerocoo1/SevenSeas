//
//  PhotoThumbnailView.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import SwiftUI
import NukeUI

struct PhotoThumbnailView: View {
    let photo: Photo

    var body: some View {
        GeometryReader { geometry in
            LazyImage(url: photo.urls.small) { state in
                if let image = state.image {
                    image.resizable().aspectRatio(contentMode: .fill)
                } else {
                    Color.gray.opacity(0.2)
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .frame(maxWidth: .infinity, minHeight: 120, maxHeight: 120)
        .clipped()
        .aspectRatio(1, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
