//
//  PaginatedStoriesInteractor.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

final class PaginatedStoriesInteractor: PaginatedStoriesProvider {
    private let repository: StoryRepository
    private var currentPage: Int = 0
    private let pageSize: Int

    init(repository: StoryRepository, pageSize: Int = 10) {
        self.repository = repository
        self.pageSize = pageSize
    }

    func reset() {
        currentPage = 0
    }

    func fetchNextPage() async throws -> [UserWithStories] {
        let all = try await repository.getAllUserWithStories()
        let total = all.count

        guard total > 0 else {
            throw RepositoryError.invalidData
        }

        // Slide window forward for each page (modulo to wrap around)
        let startIndex = (currentPage * pageSize / 2) % total
        let indices = (0..<pageSize).map { (startIndex + $0) % total }
        let pageSlice = indices.map { all[$0] }

        // Offset user and story IDs to keep them unique
        let offset = currentPage * 1000
        let adjustedBatch = pageSlice.map { userWithStories in
            let newUser = User(
                id: userWithStories.user.id + offset,
                name: userWithStories.user.name,
                profilePictureURL: userWithStories.user.profilePictureURL
            )

            let newStories = userWithStories.stories.map { story in
                Story(
                    id: UUID(),
                    userId: newUser.id,
                    imageURL: story.imageURL,
                    timestamp: story.timestamp
                )
            }

            return UserWithStories(user: newUser, stories: newStories)
        }

        currentPage += 1
        return adjustedBatch
    }
}
