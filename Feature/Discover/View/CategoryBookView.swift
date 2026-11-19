import SwiftUI
//
//  CategoryBookView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct CategoryBooksView: View {
    @State private var viewModel: CategoryBooksViewModel

    init(viewModel: CategoryBooksViewModel) {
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
                    title: "Couldn't load books",
                    message: message,
                    actionTitle: "Try again"
                ) {
                    Task { await viewModel.load() }
                }
            case .loaded:
                if viewModel.books.isEmpty {
                    EmptyStateView(
                        symbol: viewModel.category.symbol,
                        title: "Nothing here yet",
                        message: "New \(viewModel.category.title.lowercased()) books are coming soon."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: Spacing.m) {
                            ForEach(viewModel.books) { book in
                                NavigationLink(value: Route.bookDetails(book.id)) {
                                    BookRowView(book: book)
                                }
                                .buttonStyle(.scale)
                            }
                        }
                        .padding(.horizontal, Spacing.l)
                        .padding(.bottom, Spacing.xl)
                    }
                    .scrollIndicators(.hidden)
                }
            }
        }
        .screenBackground()
        .navigationTitle(viewModel.category.title)
        .navigationBarTitleDisplayMode(.large)
        .task { await viewModel.load() }
    }
}
