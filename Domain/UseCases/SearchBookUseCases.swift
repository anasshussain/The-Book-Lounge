import Foundation
//
//  SearchBookUseCases.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//
struct SearchBookUseCases: Sendable {
    private let repository: any BookRepository
    
    init(repository: any BookRepository) {
        self.repository = repository
    }
    
    func execute(query: String) async throws -> [Book] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return [] }
        return try await repository.searchBooks(query: trimmed)
    }
}
