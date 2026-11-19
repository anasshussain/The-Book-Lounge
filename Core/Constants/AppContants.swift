import Foundation
//
//  AppContants.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

enum AppConstants {
    static let appName = "The Book Lounge"

    enum Keys {
        static let onboardingCompleted = "onboarding.completed"
        static let user = "session.user"
        static let library = "session.library"
        static let progress = "session.progress"
        static let favorites = "favorites.ids"
        static let notifications = "settings.notifications"
    }

    enum Mock {
        static let latency: Duration = .milliseconds(700)
    }
}
