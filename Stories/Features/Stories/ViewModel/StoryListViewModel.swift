//
//  StoryListViewModel.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

@MainActor
final class StoryListViewModel: ObservableObject {
    @Published var userWithStories: [UserWithStories] = []
    @Published var isInitialLoading: Bool = false
    @Published var isLoadingMore: Bool = false
    @Published var errorMessage: String? = nil
    
    let storyPersistence: StoryPersistence
    private let paginationService: PaginatedStoriesProvider
    
    init(
        storyPersistence: StoryPersistence,
        paginationService: PaginatedStoriesProvider
    ) {
        self.storyPersistence = storyPersistence
        self.paginationService = paginationService
    }
    
    func loadInitialStories() async {
        isInitialLoading = true
        errorMessage = nil
        userWithStories = []
        paginationService.reset()
        
        await loadMoreStories()
        
        isInitialLoading = false
    }
    
    func loadMoreStories() async {
        guard !isLoadingMore else { return }
        isLoadingMore = true
        
        do {
            let nextPage = try await paginationService.fetchNextPage()
            userWithStories.append(contentsOf: nextPage)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoadingMore = false
    }
    
    // MARK: - State Accessors
    
    func isStorySeen(_ storyId: UUID) -> Bool {
        storyPersistence.getState(for: storyId).isSeen
    }
    
    func isStoryLiked(_ storyId: UUID) -> Bool {
        storyPersistence.getState(for: storyId).isLiked
    }
    
    func markStorySeen(_ storyId: UUID) {
        storyPersistence.markSeen(storyId)
    }
    
    func toggleStoryLike(_ storyId: UUID) {
        storyPersistence.toggleLike(storyId)
    }
}
