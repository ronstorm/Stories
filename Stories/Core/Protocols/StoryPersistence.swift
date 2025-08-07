//
//  StoryPersistence.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

/// Represents a protocol for persisting and retrieving story interaction states.
protocol StoryPersistence {
    
    /// Returns the stored state (seen, liked) for a specific story.
    func getState(for storyId: UUID) -> StoryState

    /// Marks the story as seen.
    func markSeen(_ storyId: UUID)

    /// Toggles the liked state for the story.
    func toggleLike(_ storyId: UUID)

    /// Persists the current state to disk or storage.
    func save()

    /// Optionally, loads any stored state from disk or storage into memory.
    func load()

    /// Returns the complete mapping of all story states (for debugging or syncing).
    func allStates() -> [UUID: StoryState]
}
