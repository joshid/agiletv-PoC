//
//  RepositoryDTO.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

struct RepositoryDTO: Codable {
    let name: String
    let owner: UserDTO?
    let language: String?

    enum CodingKeys: String, CodingKey {
        case name
        case owner
        case language
    }
}

extension RepositoryDTO {
    func toDomain() -> Repository {
        Repository(
            name: name,
            owner: owner?.toDomain() ?? User(avatarURL: ""),
            language: language
        )
    }
}
