//
//  UserWithStories.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct UserWithStories: Identifiable, Equatable {
    let user: User
    let stories: [Story]

    var id: Int { user.id }
}
