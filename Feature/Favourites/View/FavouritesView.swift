import SwiftUI
//
//  FavouritesView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct FavouritesView: View {
    @State private var viewModel: FavouriteViewModel
        @Environment(FavoritesState.self) private var favorites
        @Environment(AppRouter.self) private var router

        init(viewModel: FavouriteViewModel) {
            _viewModel = State(initialValue: viewModel)
        }
    
    var body: some View {
           Group {
               switch viewModel.state {
               case .idle, .loading:
                   LoadingView()
               case .failed(let message):
                   EmptyStateView(
                       symbol: "wifi.exclamationmark",
                       title: "Couldn't load favorites",
                       message: message,
                       actionTitle: "Try again"
                   ) {
                       Task { await viewModel.load() }
                   }
               case .loaded:
                   loadedContent
               }
           }
           .screenBackground()
           .navigationTitle("Favorites")
           .task { await viewModel.load() }
       }

       @ViewBuilder
       private var loadedContent: some View {
           let books = viewModel.books(for: favorites.ids)

           if books.isEmpty {
               EmptyStateView(
                   symbol: "heart",
                   title: "No favorites yet",
                   message: "Tap the heart on any book to save it here.",
                   actionTitle: "Discover books"
               ) {
                   router.selectedTab = .discover
               }
           } else {
               List {
                   ForEach(books) { book in
                       Button {
                           router.push(.bookDetails(book.id))
                       } label: {
                           BookRowView(book: book)
                       }
                       .buttonStyle(.plain)
                       .listRowBackground(Color.clear)
                       .listRowSeparator(.hidden)
                       .listRowInsets(EdgeInsets(top: 6, leading: Spacing.l, bottom: 6, trailing: Spacing.l))
                       .swipeActions {
                           Button("Remove", role: .destructive) {
                               favorites.toggle(book.id)
                           }
                       }
                   }
               }
               .listStyle(.plain)
               .scrollContentBackground(.hidden)
               .animation(AppTheme.spring, value: favorites.ids)
           }
       }
   }
