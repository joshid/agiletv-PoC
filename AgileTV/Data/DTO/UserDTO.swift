//
//  UserDTO.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

struct UserDTO: Codable {
    let avatarURL: String?

    enum CodingKeys: String, CodingKey {
        case avatarURL = "avatar_url"
    }
}

extension UserDTO {
    func toDomain() -> User {
        User(avatarURL: avatarURL ?? "")
    }
}
