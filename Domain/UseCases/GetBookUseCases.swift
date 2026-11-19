import Foundation
//
//  GetBookUseCases.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct GetBooksUseCase: Sendable {
    private let repository: any BookRepository

    init(repository: any BookRepository) {
        self.repository = repository
    }

    func execute(category: BookCategory? = nil) async throws -> [Book] {
        let books = try await repository.fetchBooks()
        guard let category else { return books }
        return books.filter { $0.category == category }
    }
}
