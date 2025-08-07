//
//  DefaultStoryRepository.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

final class DefaultStoryRepository: StoryRepository {
    
    // Path to local users.json
    private let fileName = "users"
    private let fileExtension = "json"
    
    func getAllUsers() async throws -> [User] {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: fileExtension) else {
            throw RepositoryError.fileNotFound
        }

        let data = try Data(contentsOf: url)
        guard let wrapper = try? JSONDecoder().decode(UserPagesWrapper.self, from: data) else {
            throw RepositoryError.decodingFailed
        }
        let allUserDTOs = wrapper.pages.flatMap { $0.users }
        return UserMapper.mapList(allUserDTOs)
    }

    func getAllUserWithStories() async throws -> [UserWithStories] {
        let users = try await getAllUsers()

        return users.map { user in
            let stories = MockStoryGenerator.generateStories(for: user.id)
            return UserWithStories(user: user, stories: stories)
        }
    }
}
