//
//  StoryRepository.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

protocol StoryRepository {
    /// Loads and returns the full list of users.
    func getAllUsers() async throws -> [User]

    /// Returns all user + story combinations.
    func getAllUserWithStories() async throws -> [UserWithStories]
}
