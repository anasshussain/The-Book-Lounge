import Foundation
//
//  RemoteDataSource.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

protocol RemoteDataSource {
    func fetchBooks() async throws -> [BookDTO]
}

struct MockRemoteDataSource: RemoteDataSource {
    func fetchBooks() async throws -> [BookDTO] {
        try await Task.sleep(for: AppConstants.Mock.latency)
        return Self.catalog
    }
    
    private static let catalog: [BookDTO] = [
           BookDTO(
               id: "rich-dad-poor-dad", title: "Rich Dad Poor Dad", author: "Robert T. Kiyosaki",
               description: "Two father figures, two opposite attitudes to money. Kiyosaki's classic argues that financial literacy, owning assets and the right mindset matter more than a big salary.",
               category: "finance", priceUSD: 12.99, rating: 4.7, ratingsCount: 98_400, pages: 336, year: 1997,
               featured: true, coverBackground: 0xE8472B, coverAccent: 0xFFE9D6, coverSymbol: "banknote"
           ),
           BookDTO(
               id: "richest-man-in-babylon", title: "The Richest Man in Babylon", author: "George S. Clason",
               description: "Short parables set in ancient Babylon that teach timeless money rules: pay yourself first, control your spending, make your gold work for you and protect it from loss.",
               category: "finance", priceUSD: 9.99, rating: 4.8, ratingsCount: 61_200, pages: 144, year: 1926,
               featured: true, coverBackground: 0x1F3A4D, coverAccent: 0xE8A23B, coverSymbol: "building.columns"
           ),
           BookDTO(
               id: "think-and-grow-rich", title: "Think and Grow Rich", author: "Napoleon Hill",
               description: "Napoleon Hill turns his study of successful people into a set of principles: burning desire, faith, persistence and a definite plan to reach your goal.",
               category: "selfGrowth", priceUSD: 10.99, rating: 4.6, ratingsCount: 84_700, pages: 238, year: 1937,
               featured: true, coverBackground: 0x1A1A1A, coverAccent: 0xE8A23B, coverSymbol: "lightbulb"
           ),
           BookDTO(
               id: "atomic-habits", title: "Atomic Habits", author: "James Clear",
               description: "A practical system for building good habits and breaking bad ones, based on tiny changes that compound into remarkable results over time.",
               category: "productivity", priceUSD: 16.99, rating: 4.9, ratingsCount: 142_000, pages: 320, year: 2018,
               featured: true, coverBackground: 0xF5D547, coverAccent: 0x1A1A1A, coverSymbol: "arrow.triangle.2.circlepath"
           ),
           BookDTO(
               id: "psychology-of-money", title: "The Psychology of Money", author: "Morgan Housel",
               description: "Short stories about how behaviour, luck and patience shape financial outcomes far more than intelligence or spreadsheets ever will.",
               category: "finance", priceUSD: 14.99, rating: 4.7, ratingsCount: 77_300, pages: 256, year: 2020,
               featured: false, coverBackground: 0xA9B9A1, coverAccent: 0x2B3A2F, coverSymbol: "chart.line.uptrend.xyaxis"
           ),
           BookDTO(
               id: "the-alchemist", title: "The Alchemist", author: "Paulo Coelho",
               description: "A shepherd boy leaves Spain for the Egyptian desert in search of treasure, and learns to listen to his heart and read the signs along the way.",
               category: "fiction", priceUSD: 11.99, rating: 4.6, ratingsCount: 120_500, pages: 208, year: 1988,
               featured: false, coverBackground: 0xC9772B, coverAccent: 0xFFF1D0, coverSymbol: "sun.max"
           ),
           BookDTO(
               id: "deep-work", title: "Deep Work", author: "Cal Newport",
               description: "The case for distraction-free focus as a rare and valuable skill in a noisy world, with clear rules for training it.",
               category: "productivity", priceUSD: 15.99, rating: 4.5, ratingsCount: 46_800, pages: 304, year: 2016,
               featured: false, coverBackground: 0x2B4C7E, coverAccent: 0xFFFFFF, coverSymbol: "scope"
           ),
           BookDTO(
               id: "zero-to-one", title: "Zero to One", author: "Peter Thiel",
               description: "Notes on building companies that create something genuinely new instead of copying what already works.",
               category: "business", priceUSD: 15.99, rating: 4.4, ratingsCount: 39_100, pages: 224, year: 2014,
               featured: false, coverBackground: 0x6D4BD8, coverAccent: 0xFFFFFF, coverSymbol: "arrow.up.right"
           ),
           BookDTO(
               id: "mans-search-for-meaning", title: "Man's Search for Meaning", author: "Viktor E. Frankl",
               description: "A psychiatrist's memoir of surviving the camps, and the idea that finding purpose, even in suffering, is what keeps us going.",
               category: "psychology", priceUSD: 11.49, rating: 4.8, ratingsCount: 90_300, pages: 184, year: 1946,
               featured: false, coverBackground: 0x6B4E71, coverAccent: 0xF7EFD2, coverSymbol: "heart"
           ),
           BookDTO(
               id: "thinking-fast-and-slow", title: "Thinking, Fast and Slow", author: "Daniel Kahneman",
               description: "Kahneman explores the two systems that drive how we think, fast intuition and slow reasoning, and the biases that sit between them.",
               category: "psychology", priceUSD: 17.99, rating: 4.5, ratingsCount: 58_900, pages: 499, year: 2011,
               featured: false, coverBackground: 0xD94F5C, coverAccent: 0xFFFFFF, coverSymbol: "brain.head.profile"
           ),
           BookDTO(
               id: "the-lean-startup", title: "The Lean Startup", author: "Eric Ries",
               description: "A method for building products through fast experiments, validated learning and quick pivots instead of long guesses.",
               category: "business", priceUSD: 16.49, rating: 4.4, ratingsCount: 33_600, pages: 336, year: 2011,
               featured: false, coverBackground: 0x0F6E56, coverAccent: 0xE1F5EE, coverSymbol: "flask"
           )
       ]
   }
