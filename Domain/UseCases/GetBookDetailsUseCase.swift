import Foundation
//
//  GetBookDetailsUseCase.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct GetBookDetailsUseCase: Sendable {
    private let repository: any BookRepository

    init(repository: any BookRepository) {
        self.repository = repository
    }

    func execute(id: Book.ID) async throws -> Book {
        try await repository.fetchBook(id: id)
    }
}
