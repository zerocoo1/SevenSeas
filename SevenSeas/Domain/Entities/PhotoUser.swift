//
//  PhotoUser.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct PhotoUser: Identifiable, Equatable, Hashable {
    let id: String
    let username: String
    let name: String
    let profileImageURL: URL?
}
