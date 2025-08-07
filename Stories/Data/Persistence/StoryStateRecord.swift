//
//  StoryStateRecord.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct StoryStateRecord: Codable {
    let storyId: UUID
    var isSeen: Bool
    var isLiked: Bool
}
