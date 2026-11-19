import Foundation
import Observation
//
//  AuthViewModel.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class AuthViewModel {
    var name = ""
    var email = ""
    private(set) var isLoading = false

    private let session: SessionState

    init(session: SessionState) {
        self.session = session
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedEmail: String {
        email.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var emailError: String? {
        guard !trimmedEmail.isEmpty, !Self.isValidEmail(trimmedEmail) else { return nil }
        return "Enter a valid email address"
    }

    var canSubmit: Bool {
        !trimmedName.isEmpty && Self.isValidEmail(trimmedEmail) && !isLoading
    }

    func submit() async {
        guard canSubmit else { return }
        await signIn(name: trimmedName, email: trimmedEmail)
    }

    func continueAsGuest() async {
        await signIn(name: "Guest", email: "guest@thebooklounge.app")
    }

    private func signIn(name: String, email: String) async {
        isLoading = true
        try? await Task.sleep(for: .milliseconds(700))
        session.signIn(name: name, email: email)
        isLoading = false
    }

    private static func isValidEmail(_ value: String) -> Bool {
        let parts = value.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2, !parts[0].isEmpty else { return false }
        let domain = parts[1]
        return domain.contains(".") && !domain.hasPrefix(".") && !domain.hasSuffix(".")
    }
}
