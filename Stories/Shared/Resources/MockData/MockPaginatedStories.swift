//
//  MockPaginatedStories.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

final class MockPaginatedStories: PaginatedStoriesProvider {
    private var callCount: Int = 0

    func reset() {
        callCount = 0
    }

    func fetchNextPage() async throws -> [UserWithStories] {
        callCount += 1

        let user = User(
            id: callCount,
            name: "Mock User \(callCount)",
            profilePictureURL: URL(string: "https://i.pravatar.cc/300?u=\(callCount)")!
        )

        let stories = (0..<3).map { index in
            Story(
                id: UUID(),
                userId: user.id,
                imageURL: URL(string: "https://picsum.photos/id/\(user.id * 10 + index)/400/600")!,
                timestamp: Date().addingTimeInterval(-Double(index * 3600))
            )
        }

        return [UserWithStories(user: user, stories: stories)]
    }
}
