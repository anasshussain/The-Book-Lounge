import SwiftUI
//
//  AppRouter.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

enum AppTab: String, CaseIterable, Hashable, Sendable {
    case home, discover, library, favorites, profile
}

enum Route: Hashable {
    case bookDetails(Book.ID)
    case category(BookCategory)
    case search
}

@Observable
@MainActor
final class AppRouter {
    var selectedTab: AppTab = .home

    var homePath = NavigationPath()
    var discoverPath = NavigationPath()
    var libraryPath = NavigationPath()
    var favoritesPath = NavigationPath()
    var profilePath = NavigationPath()

    func push(_ route: Route) {
        switch selectedTab {
        case .home: homePath.append(route)
        case .discover: discoverPath.append(route)
        case .library: libraryPath.append(route)
        case .favorites: favoritesPath.append(route)
        case .profile: profilePath.append(route)
        }
    }
}

struct AppDestinationsModifier: ViewModifier {
    @Environment(DependencyContainer.self) private var container

    func body(content: Content) -> some View {
        content.navigationDestination(for: Route.self) { route in
            switch route {
            case .bookDetails(let id):
                BookDetailsView(viewModel: container.makeBookDetailsViewModel(bookID: id))
            case .category(let category):
                CategoryBooksView(viewModel: container.makeCategoryBooksViewModel(category: category))
            case .search:
                SearchView(viewModel: container.makeSearchViewModel())
            }
        }
    }
}
