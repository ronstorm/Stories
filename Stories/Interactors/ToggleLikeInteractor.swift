//
//  ToggleLikeInteractor.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct ToggleLikeInteractor {
    private let persistence: StoryPersistence

    init(persistence: StoryPersistence) {
        self.persistence = persistence
    }

    func execute(storyId: UUID) {
        persistence.toggleLike(storyId)
    }
}
