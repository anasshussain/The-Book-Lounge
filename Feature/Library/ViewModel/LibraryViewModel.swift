import Foundation
import Observation
//
//  LibraryViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class LibraryViewModel {
    enum Filter: String, CaseIterable, Identifiable {
        case all, reading, finished

        var id: String { rawValue }

        var title: String {
            switch self {
            case .all: "All"
            case .reading: "Reading"
            case .finished: "Finished"
            }
        }
    }

    var filter: Filter = .all
    private(set) var state: LoadState = .idle
    private var catalog: [Book] = []

    private let getBooks: GetBooksUseCase

    init(getBooks: GetBooksUseCase) {
        self.getBooks = getBooks
    }

    /// Library ke ids + progress se visible books nikalta hai (library ka order barqarar rehta hai).
    func visibleBooks(libraryIDs: [Book.ID], progress: [Book.ID: Double]) -> [Book] {
        let byID = Dictionary(uniqueKeysWithValues: catalog.map { ($0.id, $0) })
        let owned = libraryIDs.compactMap { byID[$0] }

        switch filter {
        case .all:
            return owned
        case .reading:
            return owned.filter { (progress[$0.id] ?? 0) < 1 }
        case .finished:
            return owned.filter { (progress[$0.id] ?? 0) >= 1 }
        }
    }

    func load() async {
        if state == .loading || state == .loaded { return }
        state = .loading

        do {
            catalog = try await getBooks.execute()
            state = .loaded
        } catch is CancellationError {
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
