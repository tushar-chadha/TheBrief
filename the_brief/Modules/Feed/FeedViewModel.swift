//
//  FeedViewModel.swift
//  the_brief
//
//  Created by tushar on 25/06/26.
//

import Foundation
import Observation

@Observable

// @Observable is iOS 17's modern replacement for ObservableObject
// No need for @Published — every stored property is observed automatically
// Views that read a property auto-update when that property changes

class FeedViewModel {

    // MARK: State
    var articles: [Article] = []
    var isLoading: Bool = false
    var error: AppError? = nil
    var SelectedOption: String = "world"

    // MARK: Pagination
    var currentPage: Int = 1
    var hasMorePages: Bool = true
    var isFetchingMore: Bool = false

    let sections = [
        "world", "technology", "business",
        "science", "politics", "culture", "sport",
    ]

    //MARK: - load initial articles
    private let network = NetworkService.shared

    @MainActor
    func loadFeed() async {
        guard !isLoading else { return }
        isLoading = true
        error = nil
        currentPage = 1

        do {
            let fetched = try await network.fetchArticles(
                section: SelectedOption,
                page: currentPage
            )
            articles = fetched
            hasMorePages = !fetched.isEmpty
        } catch let appError as AppError {
            error = appError

        } catch {
            self.error = .unknown(error)
        }
        isLoading = false
    }

    //MARK: - Load next page (pagination)

    @MainActor
    func loadMore() async {

        guard !isFetchingMore, hasMorePages else { return }
        isFetchingMore = true
        currentPage += 1
        do {
            let fetched = try await network.fetchArticles(
                section: SelectedOption,
                page: currentPage
            )
            articles.append(contentsOf: fetched)
            hasMorePages = !fetched.isEmpty
        } catch { currentPage -= 1 }
        isFetchingMore = false
    }

    // Mark: Switch section
    @MainActor
    func selectSection(_ section: String) async {
        guard section != SelectedOption else { return }
        SelectedOption = section
        await loadFeed()
    }
}
