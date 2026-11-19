import Foundation
import Observation
//
//  FavoriteState.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor

final class FavoritesState {
    private(set) var ids: Set<Book.ID>

    init() {
        ids = PersistenceStore.load(Set<Book.ID>.self, key: AppConstants.Keys.favorites) ?? []
    }

    func contains(_ id: Book.ID) -> Bool {
        ids.contains(id)
    }

    func toggle(_ id: Book.ID) {
        if ids.contains(id) {
            ids.remove(id)
        } else {
            ids.insert(id)
        }
        PersistenceStore.save(ids, key: AppConstants.Keys.favorites)
    }
}
