//
//  UserDefaultsStoryPersistence.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

final class UserDefaultsStoryPersistence: StoryPersistence {
    private let storageKey = "story_states"
    private var stateMap: [UUID: StoryState] = [:]

    init() {
        load()
    }

    func getState(for storyId: UUID) -> StoryState {
        stateMap[storyId] ?? StoryState(isSeen: false, isLiked: false)
    }

    func markSeen(_ storyId: UUID) {
        updateState(for: storyId) { $0.isSeen = true }
    }

    func toggleLike(_ storyId: UUID) {
        updateState(for: storyId) { $0.isLiked.toggle() }
    }

    func save() {
        let records: [StoryStateRecord] = stateMap.map { id, state in
            StoryStateRecord(storyId: id, isSeen: state.isSeen, isLiked: state.isLiked)
        }

        if let data = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let records = try? JSONDecoder().decode([StoryStateRecord].self, from: data)
        else {
            return
        }

        self.stateMap = Dictionary(uniqueKeysWithValues: records.map {
            ($0.storyId, StoryState(isSeen: $0.isSeen, isLiked: $0.isLiked))
        })
    }

    func allStates() -> [UUID: StoryState] {
        stateMap
    }

    // MARK: - Private

    private func updateState(for storyId: UUID, mutate: (inout StoryState) -> Void) {
        var current = getState(for: storyId)
        mutate(&current)
        stateMap[storyId] = current
        save()
    }
}
