import SwiftUI
//
//  The_Book_LoungeApp.swift
//  The Book Lounge
//
//  Created by Anas on 14/11/2026.
//

@main
struct TheBookLoungeApp: App {
    @State private var container = DependencyContainer()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(container)
                .environment(container.appState)
                .environment(container.session)
                .environment(container.favorites)
                .environment(container.router)
                .preferredColorScheme(.light)
                .tint(AppColors.accent)
        }
    }
}
//#Preview(body: <#T##() -> any View#>)
