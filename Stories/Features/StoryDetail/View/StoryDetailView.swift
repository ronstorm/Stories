//
//  StoryDetailView.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import SwiftUI

struct StoryDetailView: View {
    @ObservedObject var viewModel: StoryDetailViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            // Background Image
            AsyncImage(url: viewModel.currentStory.imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.black)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .clipped()
                case .failure:
                    Color.gray
                        .overlay(Text("Failed to load image").foregroundColor(.white))
                @unknown default:
                    EmptyView()
                }
            }
            .ignoresSafeArea()

            // Top Controls
            VStack {
                HStack {
                    // User Info
                    AsyncImage(url: viewModel.user.profilePictureURL) { image in
                        image.resizable()
                    } placeholder: {
                        Circle().fill(Color.gray)
                    }
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())

                    Text(viewModel.user.name)
                        .font(.headline)
                        .foregroundColor(.white)

                    Spacer()

                    // Dismiss Button
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.white)
                            .font(.title2)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 40)

                Spacer()

                // Bottom Controls
                HStack {
                    // Previous
                    Button(action: {
                        viewModel.showPreviousStory()
                    }) {
                        Image(systemName: "chevron.left.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(viewModel.hasPrevious ? .white : .gray)
                    }
                    .disabled(!viewModel.hasPrevious)

                    Spacer()

                    // Like Button
                    Button(action: {
                        viewModel.toggleLike()
                    }) {
                        Image(systemName: viewModel.isLiked(viewModel.currentStory) ? "heart.fill" : "heart")
                            .font(.system(size: 30))
                            .foregroundColor(.red)
                    }

                    Spacer()

                    // Next
                    Button(action: {
                        viewModel.showNextStory()
                    }) {
                        Image(systemName: "chevron.right.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(viewModel.hasNext ? .white : .gray)
                    }
                    .disabled(!viewModel.hasNext)
                }
                .padding(.bottom, 40)
                .padding(.horizontal, 30)
            }
        }
    }
}

#Preview {
    let user = User(id: 1, name: "Neo", profilePictureURL: URL(string: "https://i.pravatar.cc/300?u=1")!)
    let stories = MockStoryGenerator.generateStories(for: 1)
    let viewModel = StoryDetailViewModel(
        userWithStories: UserWithStories(user: user, stories: stories),
        storyPersistence: MockStoryPersistence()
    )
    return StoryDetailView(viewModel: viewModel)
}
