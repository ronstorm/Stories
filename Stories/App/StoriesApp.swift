//
//  StoriesApp.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import SwiftUI

@main
struct StoriesApp: App {
    var body: some Scene {
        WindowGroup {
            let persistence = UserDefaultsStoryPersistence()
            let repository = DefaultStoryRepository()
            let interactor = PaginatedStoriesInteractor(repository: repository)
            let viewModel = StoryListViewModel(
                storyPersistence: persistence,
                paginationService: interactor
            )

            StoryListView(viewModel: viewModel)
        }
    }
}
