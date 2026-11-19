import SwiftUI
//
//  MainTabView.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

struct MainTabView: View {
    @Environment(AppRouter.self) private var router
    @Environment(DependencyContainer.self) private var container

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            Tab("Home", systemImage: "house", value: AppTab.home) {
                NavigationStack(path: $router.homePath) {
                    HomeView(viewModel: container.makeHomeViewModel())
                        .modifier(AppDestinationsModifier())
                }
            }

            Tab("Discover", systemImage: "square.grid.2x2", value: AppTab.discover) {
                NavigationStack(path: $router.discoverPath) {
                    DiscoverView(viewModel: container.makeDiscoverViewModel())
                        .modifier(AppDestinationsModifier())
                }
            }

            Tab("Library", systemImage: "books.vertical", value: AppTab.library) {
                NavigationStack(path: $router.libraryPath) {
                    LibraryView(viewModel: container.makeLibraryViewModel())
                        .modifier(AppDestinationsModifier())
                }
            }

            Tab("Favorites", systemImage: "heart", value: AppTab.favorites) {
                NavigationStack(path: $router.favoritesPath) {
                    FavouritesView(viewModel: container.makeFavoritesViewModel())
                        .modifier(AppDestinationsModifier())
                }
            }

            Tab("Profile", systemImage: "person", value: AppTab.profile) {
                NavigationStack(path: $router.profilePath) {
                    ProfileView(viewModel: container.makeProfileViewModel())
                        .modifier(AppDestinationsModifier())
                }
            }
        }
        .tint(AppColors.accent)
    }
}
