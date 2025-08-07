//
//  StoryListView.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import SwiftUI

struct StoryListView: View {
    @StateObject var viewModel: StoryListViewModel

    @State private var selectedUserWithStories: UserWithStories?
    @State private var selectedIndex: Int = 0

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                if viewModel.isInitialLoading {
                    ProgressView("Loading stories...")
                        .padding()
                } else if let error = viewModel.errorMessage {
                    Text("⚠️ \(error)")
                        .foregroundColor(.red)
                        .padding()
                } else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(Array(viewModel.userWithStories.enumerated()), id: \.element.id) { index, userData in
                                if let firstStory = userData.stories.first {
                                    StoryAvatarView(
                                        user: userData.user,
                                        isSeen: viewModel.isStorySeen(firstStory.id)
                                    )
                                    .onTapGesture {
                                        selectedUserWithStories = userData
                                        selectedIndex = 0
                                    }
                                }
                            }

                            // Load More Button
                            Button("Load More") {
                                Task {
                                    await viewModel.loadMoreStories()
                                }
                            }
                            .buttonStyle(.bordered)
                        }
                        .padding(.horizontal)
                    }

                    if viewModel.isLoadingMore {
                        ProgressView()
                            .frame(height: 50)
                            .padding(.leading)
                    }
                }
            }
            .task {
                await viewModel.loadInitialStories()
            }
            .navigationDestination(isPresented: Binding<Bool>(
                get: { selectedUserWithStories != nil },
                set: { if !$0 { selectedUserWithStories = nil } })
            ) {
                if let selected = selectedUserWithStories {
                    let detailVM = StoryDetailViewModel(
                        userWithStories: selected,
                        initialIndex: selectedIndex,
                        storyPersistence: viewModel.storyPersistence
                    )
                    StoryDetailView(viewModel: detailVM)
                }
            }
        }
    }
}


#Preview {
    StoryListView(viewModel: .init(
        storyPersistence: MockStoryPersistence(),
        paginationService: MockPaginatedStories()
    ))
}
