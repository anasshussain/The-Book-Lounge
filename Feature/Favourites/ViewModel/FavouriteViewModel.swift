import Foundation
import Observation
//
//  FavouriteViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//
@Observable
@MainActor

final class FavouriteViewModel {
    private(set) var state: LoadState = .idle
    private var catalog: [Book] = []
    
    private let getBooks: GetBooksUseCase
    
    init(getBooks: GetBooksUseCase) {
        self.getBooks = getBooks
    }
    
    func books(for ids: Set<Book.ID>) -> [Book] {
        catalog.filter{ids.contains($0.id)}
    }
    
    func load() async {
        if state == .loading || state == .loaded {return}
        state = .loaded
        
        do{
            catalog = try await getBooks.execute()
            state = .loaded
        } catch is CancellationError{
            state = .idle
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
