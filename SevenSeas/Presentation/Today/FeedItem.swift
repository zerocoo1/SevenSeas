//
//  FeedItem.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

enum FeedItem: Identifiable, Hashable {
    case photo(Photo)
    case sponsored(Photo)

    var id: String {
        switch self {
        case .photo(let photo):
            return photo.id
        case .sponsored(let photo):
            return "sponsored-\(photo.id)"
        }
    }

    var photo: Photo {
        switch self {
        case .photo(let photo), .sponsored(let photo):
            return photo
        }
    }
}
