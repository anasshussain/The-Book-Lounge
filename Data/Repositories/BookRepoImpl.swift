import Foundation
//
//  BookRepoImpl.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

final class BookRepositoryImpl: BookRepository {
    private let remote: any RemoteDataSource
    private let local: any LocalDataSource

    init(remote: any RemoteDataSource, local: any LocalDataSource) {
        self.remote = remote
        self.local = local
    }

    func fetchBooks() async throws -> [Book] {
        try await loadDTOs().map { BookMapper.toDomain($0) }
    }

    func fetchBook(id: Book.ID) async throws -> Book {
        let books = try await fetchBooks()
        guard let book = books.first(where: { $0.id == id }) else {
            throw BookError.notFound
        }
        return book
    }

    func searchBooks(query: String) async throws -> [Book] {
        let books = try await fetchBooks()
        return books.filter {
            $0.title.localizedCaseInsensitiveContains(query)
                || $0.author.localizedCaseInsensitiveContains(query)
                || $0.category.title.localizedCaseInsensitiveContains(query)
        }
    }

    private func loadDTOs() async throws -> [BookDTO] {
        if let cached = await local.cachedBooks() {
            return cached
        }
        let fresh = try await remote.fetchBooks()
        await local.store(fresh)
        return fresh
    }
}
