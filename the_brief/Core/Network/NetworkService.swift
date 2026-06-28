//
//  NetworkService.swift
//  the_brief
//
//  Created by tushar on 24/06/26.
//
// Actor = thread safe
// Only one network call touches shared state at a time
import Foundation

actor NetworkService {
    static let shared = NetworkService()
    private init() {}
    private let session = URLSession.shared
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        return d
    }()

    // Generic fetch — works for any Codable type
    // T is inferred from what the caller expects
    func fetch<T: Decodable>(endpoint: GuardianEndpoint) async throws -> T {
        // Build URL safely
        guard let url = await endpoint.url else {
            throw AppError.invalidURL("\(endpoint)")
        }
        // Make the network request
        let (data, response) = try await session.data(from: url)

        // Check HTTP status code
        if let http = response as? HTTPURLResponse {
            guard (200...299).contains(http.statusCode) else {
                throw AppError.requestFailed(statusCode: http.statusCode)

            }
        }
        // Decode JSON → Swift struct
        do { return try decoder.decode(T.self, from: data) } catch {
            throw AppError.decodingFailed(error)
        }
    }
    // Convenience: fetch articles from a section
    func fetchArticles(section : String  = "world", page : Int = 1 ) async throws ->  [Article]{
        let response:  GuardianResponse = try await fetch(
            endpoint: .section(name: section, page: page)
        )
        return response.response.results
    }
    // Convenience: search articles
}
