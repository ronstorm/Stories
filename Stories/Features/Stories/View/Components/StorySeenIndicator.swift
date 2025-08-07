//
//  StorySeenIndicator.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import SwiftUI

struct StorySeenIndicator: View {
    let isSeen: Bool

    var borderColor: Color {
        isSeen ? .gray : .blue
    }

    var body: some View {
        Circle()
            .stroke(borderColor, lineWidth: 3)
    }
}

#Preview {
    VStack(spacing: 20) {
        StorySeenIndicator(isSeen: false)
            .frame(width: 60, height: 60)
            .overlay(Text("🆕"))

        StorySeenIndicator(isSeen: true)
            .frame(width: 60, height: 60)
            .overlay(Text("✅"))
    }
}
