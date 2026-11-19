import Foundation
//
//  BookMapper.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

enum BookMapper {
    static func toDomain(_ dto: BookDTO) -> Book {
        Book(
             id: dto.id,
             title: dto.title,
             author: dto.author,
             summary: dto.description,
             category: BookCategory(rawValue: dto.category) ?? .fiction,
             price: dto.priceUSD,
             rating: dto.rating,
             ratingsCount: dto.ratingsCount,
             pageCount: dto.pages,
             publishedYear: dto.year,
             isFeatured: dto.featured,
             cover: BookCover(
                background: dto.coverBackground,
                accent: dto.coverAccent,
                symbol: dto.coverSymbol
             )
        )
    }
}
