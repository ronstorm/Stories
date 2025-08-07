//
//  StoryDetailViewModel.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation
import SwiftUI

@MainActor
final class StoryDetailViewModel: ObservableObject {
    @Published var currentIndex: Int
    @Published var currentStory: Story

    let user: User
    let stories: [Story]

    private let storyPersistence: StoryPersistence

    init(userWithStories: UserWithStories, initialIndex: Int = 0, storyPersistence: StoryPersistence) {
        self.user = userWithStories.user
        self.stories = userWithStories.stories
        self.storyPersistence = storyPersistence

        let clampedIndex = initialIndex.clamped(to: 0...(userWithStories.stories.count - 1))
        let story = userWithStories.stories[clampedIndex]

        self.currentIndex = clampedIndex
        self.currentStory = story

        markSeen(story)
    }

    // MARK: - Navigation

    func showNextStory() {
        guard currentIndex < stories.count - 1 else { return }
        currentIndex += 1
        currentStory = stories[currentIndex]
        markSeen(currentStory)
    }

    func showPreviousStory() {
        guard currentIndex > 0 else { return }
        currentIndex -= 1
        currentStory = stories[currentIndex]
        markSeen(currentStory)
    }

    var hasNext: Bool {
        currentIndex < stories.count - 1
    }

    var hasPrevious: Bool {
        currentIndex > 0
    }

    // MARK: - State Handling

    func isLiked(_ story: Story) -> Bool {
        storyPersistence.getState(for: story.id).isLiked
    }

    func toggleLike() {
        storyPersistence.toggleLike(currentStory.id)
    }

    private func markSeen(_ story: Story) {
        storyPersistence.markSeen(story.id)
    }
}

// MARK: - Clamping Extension

private extension Comparable {
    func clamped(to limits: ClosedRange<Self>) -> Self {
        return min(max(self, limits.lowerBound), limits.upperBound)
    }
}
