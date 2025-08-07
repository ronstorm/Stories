//
//  MockStoryGenerator.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

enum MockStoryGenerator {
    
    /// Generates consistent mock stories for a given user.
    static func generateStories(for userId: Int, count: Int = 3) -> [Story] {
        (0..<count).map { index in
            Story(
                id: deterministicUUID(for: userId, index: index),
                userId: userId,
                imageURL: URL(string: "https://picsum.photos/id/\(userId * 10 + index)/400/600")!,
                timestamp: Date().addingTimeInterval(-Double(index * 3600)) // every hour ago
            )
        }
    }

    // MARK: - Helpers

    /// Generates a deterministic UUID based on userId and index
    private static func deterministicUUID(for userId: Int, index: Int) -> UUID {
        let string = "\(userId)-\(index)"
        let hash = string.hashValue
        return UUIDFromHash(hash)
    }

    /// Creates a UUID from a hash value (not cryptographically unique, but consistent)
    private static func UUIDFromHash(_ hash: Int) -> UUID {
        let hex = String(format: "%032X", abs(hash))
        let formatted = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: formatted) ?? UUID()
    }
}
