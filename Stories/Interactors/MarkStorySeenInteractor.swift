//
//  MarkStorySeenInteractor.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct MarkStorySeenInteractor {
    private let persistence: StoryPersistence

    init(persistence: StoryPersistence) {
        self.persistence = persistence
    }

    func execute(storyId: UUID) {
        persistence.markSeen(storyId)
    }
}
