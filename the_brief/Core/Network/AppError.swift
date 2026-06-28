//
//  AppError.swift
//  the_brief
//
//  Created by tushar on 24/06/26.
//
import Foundation

enum AppError: Error, LocalizedError {
    
    case invalidURL(String)
    case networkUnavailable
    case requestFailed(statusCode: Int)
    case decodingFailed(Error)
    case notAuthenticated
    case authFailed(String)
    case saveFailed(Error)
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
            case .invalidURL(let url):
                return "Invalid URL: \(url)"
            case .networkUnavailable:
                return "No internet connection."
            case .requestFailed(let code):
                return "Request failed (\(code))."
            case .decodingFailed:
                return "Failed to read response."
            case .notAuthenticated:
                return "Please sign in to continue."
            case .authFailed(let reason):
                return "Sign in failed: \(reason)"
            case .saveFailed:
                return "Failed to save."
            case .unknown(let error):
                return error.localizedDescription
        }
    }
    
        // Show retry button in UI?
    var isRetryable: Bool {
        switch self {
            case .networkUnavailable, .requestFailed:
                return true
            default:
                return false
        }
    }
}
