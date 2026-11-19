import Foundation
//
//  Book.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

enum BookCategory: String, CaseIterable, Identifiable, Hashable, Sendable {
    case finance, business, selfGrowth, psychology, productivity, fiction

    var id: String { rawValue }

    var title: String {
        switch self {
        case .finance: "Finance"
        case .business: "Business"
        case .selfGrowth: "Self Growth"
        case .psychology: "Psychology"
        case .productivity: "Productivity"
        case .fiction: "Fiction"
        }
    }

    var symbol: String {
        switch self {
        case .finance: "banknote"
        case .business: "briefcase"
        case .selfGrowth: "leaf"
        case .psychology: "brain.head.profile"
        case .productivity: "bolt"
        case .fiction: "book.closed"
        }
    }
}

struct BookCover: Hashable, Sendable {
    let background: UInt32
    let accent: UInt32
    let symbol: String
}

struct Book: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let author: String
    let summary: String
    let category: BookCategory
    let price: Double
    let rating: Double
    let ratingsCount: Int
    let pageCount: Int
    let publishedYear: Int
    let isFeatured: Bool
    let cover: BookCover
}

#if DEBUG
extension Book {
    static let sample = Book(
        id: "sample",
        title: "Rich Dad Poor Dad",
        author: "Robert T. Kiyosaki",
        summary: "Sample summary.",
        category: .finance,
        price: 12.99,
        rating: 4.7,
        ratingsCount: 98_000,
        pageCount: 336,
        publishedYear: 1997,
        isFeatured: true,
        cover: BookCover(background: 0xE8472B, accent: 0xFFE9D6, symbol: "banknote")
    )
}
#endif
