import SwiftUI
//
//  RootView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct RootView: View {
    @Environment(AppState.self) private var appState
    @Environment(SessionState.self) private var session
    @Environment(DependencyContainer.self) private var container
    
    var body: some View {
        Group {
            if !appState.hasCompletedOnboarding {
                OnboardingView()
            } else if !session.isSignedIn {
                AuthView(viewModel: container.makeAuthViewModel())
            } else {
                MainTabView()
            }
        }
        .animation(.easeInOut(duration: 0.35), value: appState.hasCompletedOnboarding)
        .animation(.easeInOut(duration: 0.35), value: session.isSignedIn)
    }
}
