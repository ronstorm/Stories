//
//  UserDTO.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct UserDTO: Decodable {
    let id: Int
    let name: String
    let profile_picture_url: String
}
