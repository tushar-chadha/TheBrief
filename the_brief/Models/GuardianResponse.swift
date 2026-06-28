//
//  Article.swift
//  the_brief
//
//  Created by tushar on 25/06/26.
//
import Foundation

struct Article: Codable, Identifiable, Hashable {
    let id: String
    let webTitle: String
    let webUrl: String
    let sectionName: String
    let webPublicationDate: String
    let pillarName: String?
    let fields: ArticleFields?
}

struct ArticleFields: Codable, Hashable {
    let thumbnail: String?
    let trailText: String?
    let bodyText: String?
}

struct GuardianResponse: Codable {
    let response: GuardianResults
}

struct GuardianResults: Codable {
    let results: [Article]
    let total: Int
    let pages: Int
    let currentPage: Int
}

    // MARK: - Computed Properties
extension Article {
    
    var publicationDate: Date? {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: webPublicationDate)
    }
    
    var timeAgo: String {
        guard let date = publicationDate else { return "" }
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
    
    var estimatedReadTime: String {
        let wordCount = (fields?.trailText ?? webTitle)
            .split(separator: " ").count
        let minutes = max(1, wordCount / 200 * 8)
        return "\(minutes) min read"
    }
    
    var thumbnailURL: URL? {
        guard let urlString = fields?.thumbnail else { return nil }
        return URL(string: urlString)
    }
}
