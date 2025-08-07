//
//  UserMapper.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

enum UserMapper {
    static func map(_ dto: UserDTO) -> User? {
        guard let url = URL(string: dto.profile_picture_url) else {
            return nil
        }

        return User(
            id: dto.id,
            name: dto.name,
            profilePictureURL: url
        )
    }
    
    static func mapList(_ dtos: [UserDTO]) -> [User] {
        dtos.compactMap { map($0) }
    }
}
