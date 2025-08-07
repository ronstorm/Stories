//
//  PaginatedStoriesProvider.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

protocol PaginatedStoriesProvider {
    func reset()
    func fetchNextPage() async throws -> [UserWithStories]
}
