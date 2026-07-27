//
//  Photo.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct Photo: Identifiable, Equatable, Hashable {
    let id: String
    let description: String?
    let width: Int
    let height: Int
    let likes: Int
    let urls: PhotoURLs
    let user: PhotoUser
    var isSponsored: Bool = false
}

struct PhotoURLs: Equatable, Hashable {
    let thumb: URL
    let small: URL
    let regular: URL
    let full: URL
}
