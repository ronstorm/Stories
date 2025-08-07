//
//  RepositoryError.swift
//  Stories
//
//  Created by Amit on 7/24/25.
//

import Foundation

enum RepositoryError: Error, LocalizedError {
    case fileNotFound
    case decodingFailed
    case invalidData

    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Data file not found in bundle."
        case .decodingFailed:
            return "Failed to decode JSON data."
        case .invalidData:
            return "Data format is invalid or incomplete."
        }
    }
}
