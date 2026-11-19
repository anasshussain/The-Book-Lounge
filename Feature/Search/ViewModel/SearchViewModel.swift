import Foundation
import Observation
//
//  SearchViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor

final class SearchViewModel {
    var query = ""
    private(set) var results: [Book] = []
    private(set) var state: LoadState = .idle

    let suggestions = ["Rich", "Habits", "Money", "Babylon", "Psychology"]

    private let searchBooks: SearchBookUseCases

    init(searchBooks: SearchBookUseCases) {
        self.searchBooks = searchBooks
    }

    var hasQuery: Bool {
        !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func performSearch() async {
        guard hasQuery else {
            results = []
            state = .idle
            return
        }

        state = .loading

        do {
            try await Task.sleep(for: .milliseconds(300))
            results = try await searchBooks.execute(query: query)
            state = .loaded
        } catch is CancellationError {
            return
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
