//
//  NetworkError.swift
//  poke-tv
//
//  Created by Fernando Arocho on 9/28/25.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError(Error)
    case networkError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError(let error):
            return "Decoding error: \(error.localizedDescription)"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        }
    }
    
    static func parseError(_ error: Error) -> Self {
        if error is DecodingError {
            return .decodingError(error)
        }
        
        return .networkError(error)
    }
}

