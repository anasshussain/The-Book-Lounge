import Foundation
import Observation
//
//  AppState.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

@Observable
@MainActor
final class AppState {
    private(set) var hasCompletedOnboarding: Bool
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.hasCompletedOnboarding = defaults.bool(forKey: AppConstants.Keys.onboardingCompleted)
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        defaults.set(true, forKey: AppConstants.Keys.onboardingCompleted)
    }

    func resetOnboarding() {
        hasCompletedOnboarding = false
        defaults.set(false, forKey: AppConstants.Keys.onboardingCompleted)
    }
}
