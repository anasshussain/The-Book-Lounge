import SwiftUI
//
//  DiscoverView.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

struct DiscoverView: View {
    @State private var viewModel: DiscoverViewModel

    private let columns = [
        GridItem(.flexible(), spacing: Spacing.m),
        GridItem(.flexible(), spacing: Spacing.m)
    ]

    init(viewModel: DiscoverViewModel) {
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
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.xl) {
                        categoriesGrid
                        topRated
                    }
                    .padding(.horizontal, Spacing.l)
                    .padding(.bottom, Spacing.xxl)
                }
                .scrollIndicators(.hidden)
            }
        }
        .screenBackground()
        .navigationTitle("Discover")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: Route.search) {
                    Image(systemName: "magnifyingglass")
                }
                .accessibilityLabel("Search")
            }
        }
        .task { await viewModel.load() }
    }

    private var categoriesGrid: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            SectionHeaderView(title: "Browse by category")

            LazyVGrid(columns: columns, spacing: Spacing.m) {
                ForEach(BookCategory.allCases) { category in
                    NavigationLink(value: Route.category(category)) {
                        CategoryCard(category: category, count: viewModel.count(in: category))
                    }
                    .buttonStyle(.scale)
                }
            }
        }
        .fadeIn()
    }

    private var topRated: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            SectionHeaderView(title: "Top rated")

            ForEach(viewModel.topRated) { book in
                NavigationLink(value: Route.bookDetails(book.id)) {
                    BookRowView(book: book)
                }
                .buttonStyle(.scale)
            }
        }
        .fadeIn(delay: 0.1)
    }
}
