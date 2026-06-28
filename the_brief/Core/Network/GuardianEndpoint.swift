//
//  GuardianEndpoint.swift
//  the_brief
//
//  Created by tushar on 24/06/26.
//

import Foundation

private let apiKey = "4694ddb6-9ad9-40ef-8aac-9887334515dc"

// Never hardcode API key in source
// Store in Xcode config — for now use this
// We'll move to xcconfig before submission

enum GuardianEndpoint {

    case search(query: String, page: Int)
    case section(name: String, page: Int)
    case article(id: String)

    // Base URL for all requests
    private var baseURL: String {
        "https://content.guardianapis.com"
    }

    // Fields we always request
    // thumbnail → card image
    // trailText → standfirst/summary
    // bodyText  → full article body
    private var defaultFields: String {
        "thumbnail,trailText,bodyText"
    }

    // Builds the complete URL for each case
    var url: URL? {
        var components: URLComponents?

        switch self {

        case .search(let query, let page):
            components = URLComponents(
                string: "\(baseURL)/search"
            )
            components?.queryItems = [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "page-size", value: "20"),
                URLQueryItem(name: "show-fields", value: defaultFields),
                URLQueryItem(name: "api-key", value: apiKey),
            ]

        case .section(let name, let page):
            components = URLComponents(
                string: "\(baseURL)/search"
            )
            components?.queryItems = [
                URLQueryItem(name: "section", value: name),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "page-size", value: "20"),
                URLQueryItem(name: "show-fields", value: defaultFields),
                URLQueryItem(name: "api-key", value: apiKey),
            ]

        case .article(let id):
            components = URLComponents(
                string: "\(baseURL)/\(id)"
            )
            components?.queryItems = [
                URLQueryItem(name: "show-fields", value: defaultFields),
                URLQueryItem(name: "api-key", value: apiKey),
            ]
        }

        return components?.url
    }
}
