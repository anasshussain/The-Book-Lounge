import Foundation
import Observation
//
//  HomeViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class HomeViewModel {
    private(set) var state: LoadState = .idle
    private(set) var featured: [Book] = []
    private(set) var newest: [Book] = []
    private var allTrending: [Book] = []
    var selectedCategory: BookCategory?

    private let getBooks: GetBooksUseCase

    init(getBooks: GetBooksUseCase) {
        self.getBooks = getBooks
    }

    var trending: [Book] {
        guard let selectedCategory else { return allTrending }
        return allTrending.filter { $0.category == selectedCategory }
    }

    func toggle(_ category: BookCategory) {
        selectedCategory = (selectedCategory == category) ? nil : category
    }

    func load(force: Bool = false) async {
        if state == .loading { return }
        if state == .loaded && !force { return }
        if !force { state = .loading }

        do {
            let books = try await getBooks.execute()
            featured = books.filter(\.isFeatured)
            allTrending = books.sorted { $0.ratingsCount > $1.ratingsCount }
            newest = books.sorted { $0.publishedYear > $1.publishedYear }
            state = .loaded
        } catch is CancellationError {
            if state == .loading { state = .idle }
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
