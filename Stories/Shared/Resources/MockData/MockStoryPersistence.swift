//
//  MockStoryPersistence.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

final class MockStoryPersistence: StoryPersistence {
    private var map: [UUID: StoryState] = [:]

    func getState(for storyId: UUID) -> StoryState {
        map[storyId] ?? StoryState(isSeen: false, isLiked: false)
    }

    func markSeen(_ storyId: UUID) {
        var state = getState(for: storyId)
        state.isSeen = true
        map[storyId] = state
    }

    func toggleLike(_ storyId: UUID) {
        var state = getState(for: storyId)
        state.isLiked.toggle()
        map[storyId] = state
    }

    func save() {
        // No-op for mock
    }

    func load() {
        // No-op for mock
    }

    func allStates() -> [UUID: StoryState] {
        return map
    }
}
