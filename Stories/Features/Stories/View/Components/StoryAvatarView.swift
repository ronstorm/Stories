//
//  StoryAvatarView.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import SwiftUI

struct StoryAvatarView: View {
    let user: User
    let isSeen: Bool

    var borderColor: Color {
        isSeen ? .gray : .blue
    }

    var body: some View {
        VStack {
            AsyncImage(url: user.profilePictureURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    Color.gray.opacity(0.2)
                }
            }
            .frame(width: 60, height: 60)
            .clipShape(Circle())
            .overlay(
                StorySeenIndicator(isSeen: isSeen)
            )

            Text(user.name)
                .font(.caption)
                .lineLimit(1)
        }
    }
}

#Preview {
    StoryAvatarView(
        user: User(id: 1, name: "Neo", profilePictureURL: URL(string: "https://i.pravatar.cc/300?u=1")!),
        isSeen: false
    )
}
