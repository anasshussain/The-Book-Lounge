import Foundation
import Observation
//
//  DiscoverViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class DiscoverViewModel {
    private(set) var state: LoadState = .idle
    private(set) var books: [Book] = []

    private let getBooks: GetBooksUseCase

    init(getBooks: GetBooksUseCase) {
        self.getBooks = getBooks
    }

    var topRated: [Book] {
        Array(books.sorted { $0.rating > $1.rating }.prefix(5))
    }

    func count(in category: BookCategory) -> Int {
        books.filter { $0.category == category }.count
    }

    func load() async {
        if state == .loading || state == .loaded { return }
        state = .loading

        do {
            books = try await getBooks.execute()
            state = .loaded
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
