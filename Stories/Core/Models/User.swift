//
//  User.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct User: Identifiable, Equatable {
    let id: Int
    let name: String
    let profilePictureURL: URL
}
