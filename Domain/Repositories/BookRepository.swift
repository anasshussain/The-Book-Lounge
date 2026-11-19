import Foundation
//
//  BookRepository.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

protocol BookRepository: Sendable {
    func fetchBooks() async throws -> [Book]
    func fetchBook(id: Book.ID) async throws -> Book
    func searchBooks(query: String) async throws -> [Book]
}

enum BookError: LocalizedError, Equatable {
    case notFound

    var errorDescription: String? {
        switch self {
        case .notFound: "We couldn't find that book."
        }
    }
}
