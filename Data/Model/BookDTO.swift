import Foundation
//
//  BookDTO.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct BookDTO: Codable, Sendable {
    let id: String
    let title: String
    let author: String
    let description: String
    let category: String
    let priceUSD: Double
    let rating: Double
    let ratingsCount: Int
    let pages: Int
    let year: Int
    let featured: Bool
    let coverBackground: UInt32
    let coverAccent: UInt32
    let coverSymbol: String

    enum CodingKeys: String, CodingKey {
        case id, title, author, description, category, rating, pages, year, featured
        case priceUSD = "price_usd"
        case ratingsCount = "ratings_count"
        case coverBackground = "cover_background"
        case coverAccent = "cover_accent"
        case coverSymbol = "cover_symbol"
    }
}
