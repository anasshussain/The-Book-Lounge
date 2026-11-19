import Foundation
import Observation
//
//  BookDetailViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class BookDetailsViewModel {
    let bookID: Book.ID
    private(set) var book: Book?
    private(set) var state: LoadState = .idle
    var isDescriptionExpanded = false

    private let getBookDetails: GetBookDetailsUseCase

    init(bookID: Book.ID, getBookDetails: GetBookDetailsUseCase) {
        self.bookID = bookID
        self.getBookDetails = getBookDetails
    }

    func load() async {
        if state == .loading || state == .loaded { return }
        state = .loading

        do {
            book = try await getBookDetails.execute(id: bookID)
            state = .loaded
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
