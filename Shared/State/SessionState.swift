import Foundation
import Observation
//
//  SessionState.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

@Observable
@MainActor
final class SessionState {
    private(set) var user: User?
    private(set) var libraryIDs: [Book.ID]
    private(set) var readingProgress: [Book.ID: Double]

    var isSignedIn: Bool { user != nil }

    init() {
        user = PersistenceStore.load(User.self, key: AppConstants.Keys.user)
        libraryIDs = PersistenceStore.load([Book.ID].self, key: AppConstants.Keys.library) ?? []
        readingProgress = PersistenceStore.load([Book.ID: Double].self, key: AppConstants.Keys.progress) ?? [:]
    }

    // MARK: Auth
    func signIn(name: String, email: String) {
        let newUser = User(id: UUID().uuidString, name: name, email: email, joinedAt: .now)
        user = newUser
        PersistenceStore.save(newUser, key: AppConstants.Keys.user)
    }

    func signOut() {
        user = nil
        PersistenceStore.remove(key: AppConstants.Keys.user)
    }

    // MARK: Library
    func isInLibrary(_ id: Book.ID) -> Bool {
        libraryIDs.contains(id)
    }

    func addToLibrary(_ id: Book.ID) {
        guard !isInLibrary(id) else { return }
        libraryIDs.insert(id, at: 0)
        persistLibrary()
    }

    func removeFromLibrary(_ id: Book.ID) {
        libraryIDs.removeAll { $0 == id }
        readingProgress[id] = nil
        persistLibrary()
        persistProgress()
    }

    // MARK: Progress (0...1)
    func progress(for id: Book.ID) -> Double {
        readingProgress[id] ?? 0
    }

    func updateProgress(for id: Book.ID, to value: Double) {
        readingProgress[id] = min(max(value, 0), 1)
        persistProgress()
    }

    // MARK: Persistence
    private func persistLibrary() {
        PersistenceStore.save(libraryIDs, key: AppConstants.Keys.library)
    }
    
    private func persistProgress() {
        PersistenceStore.save(readingProgress, key: AppConstants.Keys.progress)
    }
}
