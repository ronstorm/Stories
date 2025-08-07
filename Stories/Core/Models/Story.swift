//
//  Story.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

struct Story: Identifiable, Equatable {
    let id: UUID
    let userId: Int
    let imageURL: URL
    let timestamp: Date
}
