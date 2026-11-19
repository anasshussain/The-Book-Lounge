import Foundation
import Observation
//
//  DependencyConverter.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class DependencyContainer {
    // Shared state
    let appState: AppState
    let session: SessionState
    let favorites: FavoritesState
    let router: AppRouter

    // Use cases
    private let getBooks: GetBooksUseCase
    private let searchBooks: SearchBookUseCases
    private let getBookDetails: GetBookDetailsUseCase

    init(repository: (any BookRepository)? = nil) {
        self.appState = AppState()
        self.session = SessionState()
        self.favorites = FavoritesState()
        self.router = AppRouter()

        let repository = repository ?? BookRepositoryImpl(
            remote: MockRemoteDataSource(),
            local: InMemoryLocalDataSource()
        )
        self.getBooks = GetBooksUseCase(repository: repository)
        self.searchBooks = SearchBookUseCases(repository: repository)
        self.getBookDetails = GetBookDetailsUseCase(repository: repository)
    }

    // MARK: ViewModel factories
    func makeAuthViewModel() -> AuthViewModel { AuthViewModel(session: session) }
    func makeHomeViewModel() -> HomeViewModel { HomeViewModel(getBooks: getBooks) }
    func makeDiscoverViewModel() -> DiscoverViewModel { DiscoverViewModel(getBooks: getBooks) }
    func makeSearchViewModel() -> SearchViewModel { SearchViewModel(searchBooks: searchBooks) }
    func makeLibraryViewModel() -> LibraryViewModel { LibraryViewModel(getBooks: getBooks) }
    func makeFavoritesViewModel() -> FavouriteViewModel { FavouriteViewModel(getBooks: getBooks) }
    func makeProfileViewModel() -> ProfileViewModel { ProfileViewModel() }

    func makeBookDetailsViewModel(bookID: Book.ID) -> BookDetailsViewModel {
        BookDetailsViewModel(bookID: bookID, getBookDetails: getBookDetails)
    }

    func makeCategoryBooksViewModel(category: BookCategory) -> CategoryBooksViewModel {
        CategoryBooksViewModel(category: category, getBooks: getBooks)
    }
}
