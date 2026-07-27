//
//  PhotoDTO.swift
//  SevenSeas
//
//  Created by Andrii Vysher on 27/07/2026.
//

import Foundation

struct PhotoDTO: Decodable {
    let id: String
    let description: String?
    let altDescription: String?
    let width: Int
    let height: Int
    let likes: Int
    let urls: PhotoURLsDTO
    let user: PhotoUserDTO
    let sponsorship: SponsorshipDTO?

    enum CodingKeys: String, CodingKey {
        case id, description, width, height, likes, urls, user, sponsorship
        case altDescription = "alt_description"
    }
}

struct PhotoURLsDTO: Decodable {
    let thumb: URL
    let small: URL
    let regular: URL
    let full: URL
}

struct PhotoUserDTO: Decodable {
    let id: String
    let username: String
    let name: String
    let profileImage: ProfileImageDTO?

    enum CodingKeys: String, CodingKey {
        case id, username, name
        case profileImage = "profile_image"
    }
}

struct ProfileImageDTO: Decodable {
    let small: URL
    let medium: URL
    let large: URL
}

struct SponsorshipDTO: Decodable {
    let tagline: String?
    let taglineURL: String?
    let sponsor: PhotoUserDTO

    enum CodingKeys: String, CodingKey {
        case tagline
        case taglineURL = "tagline_url"
        case sponsor
    }
}

extension PhotoDTO {
    func toDomain() -> Photo {
        Photo(
            id: id,
            description: description ?? altDescription,
            width: width,
            height: height,
            likes: likes,
            urls: urls.toDomain(),
            user: user.toDomain(),
            isSponsored: sponsorship != nil
        )
    }
}

extension PhotoURLsDTO {
    func toDomain() -> PhotoURLs {
        PhotoURLs(thumb: thumb, small: small, regular: regular, full: full)
    }
}

extension PhotoUserDTO {
    func toDomain() -> PhotoUser {
        PhotoUser(
            id: id,
            username: username,
            name: name,
            profileImageURL: profileImage?.medium
        )
    }
}

struct SearchPhotosResponseDTO: Decodable {
    let total: Int
    let totalPages: Int
    let results: [PhotoDTO]

    enum CodingKeys: String, CodingKey {
        case total, results
        case totalPages = "total_pages"
    }
}
