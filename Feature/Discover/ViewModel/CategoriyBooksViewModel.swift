import Foundation
import Observation

//
//  CategoriyBooksViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class CategoryBooksViewModel {
    let category: BookCategory
    private(set) var state: LoadState = .idle
    private(set) var books: [Book] = []

    private let getBooks: GetBooksUseCase

    init(category: BookCategory, getBooks: GetBooksUseCase) {
        self.category = category
        self.getBooks = getBooks
    }

    func load() async {
        if state == .loading || state == .loaded { return }
        state = .loading

        do {
            books = try await getBooks.execute(category: category)
            state = .loaded
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
