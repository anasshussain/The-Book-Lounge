import Foundation
//
//  LocalDataSource.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

protocol LocalDataSource: Sendable {
    func cachedBooks() async -> [BookDTO]?
    func store(_ books: [BookDTO]) async
}

actor InMemoryLocalDataSource: LocalDataSource {
    private var cache: [BookDTO]?

    func cachedBooks() -> [BookDTO]? { cache }

    func store(_ books: [BookDTO]) { cache = books }
}
