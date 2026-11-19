import SwiftUI
//
//  HomeView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct HomeView: View {
    @State private var viewModel: HomeViewModel
    @Environment(SessionState.self) private var session
    @Environment(AppRouter.self) private var router

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                header
                searchEntry
                content
            }
            .padding(.top, Spacing.m)
            .padding(.bottom, Spacing.xxl)
        }
        .scrollIndicators(.hidden)
        .screenBackground()
        .toolbar(.hidden, for: .navigationBar)
        .refreshable { await viewModel.load(force: true) }
        .task { await viewModel.load() }
    }

    // MARK: Header
    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("\(Greeting.text()), \(session.user?.firstName ?? "reader")")
                    .font(AppFont.caption)
                    .foregroundStyle(AppColors.inkSecondary)

                Text("Different stories.\nBrighter days.")
                    .font(AppFont.handwritten(30))
                    .foregroundStyle(AppColors.ink)
            }

            Spacer()

            Button {
                router.selectedTab = .profile
            } label: {
                Text(session.user?.initial ?? "B")
                    .font(AppFont.headline)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(AppColors.ink, in: Circle())
            }
            .buttonStyle(.scale)
            .accessibilityLabel("Open profile")
        }
        .padding(.horizontal, Spacing.l)
        .fadeIn()
    }

    private var searchEntry: some View {
        NavigationLink(value: Route.search) {
            HStack(spacing: Spacing.s) {
                Image(systemName: "magnifyingglass")
                Text("Search books or authors")
                Spacer()
            }
            .font(AppFont.callout)
            .foregroundStyle(AppColors.inkTertiary)
            .padding(.horizontal, Spacing.m)
            .frame(minHeight: 52)
            .cardStyle(radius: Radius.m)
        }
        .buttonStyle(.scale)
        .padding(.horizontal, Spacing.l)
        .fadeIn(delay: 0.1)
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingView(message: "Opening the lounge…")
                .frame(height: 320)
        case .failed(let message):
            EmptyStateView(
                symbol: "wifi.exclamationmark",
                title: "Couldn't load books",
                message: message,
                actionTitle: "Try again"
            ) {
                Task { await viewModel.load(force: true) }
            }
            .frame(height: 320)
        case .loaded:
            loadedSections
        }
    }

    private var loadedSections: some View {
        VStack(alignment: .leading, spacing: Spacing.xl) {
            VStack(alignment: .leading, spacing: Spacing.m) {
                SectionHeaderView(title: "Featured")
                    .padding(.horizontal, Spacing.l)
                FeaturedBooksView(books: viewModel.featured)
            }
            .fadeIn(delay: 0.15)

            categories
            trending
            newReleases
        }
    }

    private var categories: some View {
        ScrollView(.horizontal) {
            HStack(spacing: Spacing.s) {
                ForEach(BookCategory.allCases) { category in
                    CategoryChip(
                        title: category.title,
                        systemImage: category.symbol,
                        isSelected: viewModel.selectedCategory == category
                    ) {
                        viewModel.toggle(category)
                    }
                }
            }
        }
        .contentMargins(.horizontal, Spacing.l, for: .scrollContent)
        .scrollIndicators(.hidden)
        .sensoryFeedback(.selection, trigger: viewModel.selectedCategory)
    }

    private var trending: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            SectionHeaderView(title: viewModel.selectedCategory?.title ?? "Trending now")
                .padding(.horizontal, Spacing.l)

            if viewModel.trending.isEmpty {
                Text("No books in this category yet.")
                    .font(AppFont.body)
                    .foregroundStyle(AppColors.inkSecondary)
                    .padding(.horizontal, Spacing.l)
            } else {
                ScrollView(.horizontal) {
                    LazyHStack(alignment: .top, spacing: Spacing.m) {
                        ForEach(viewModel.trending) { book in
                            NavigationLink(value: Route.bookDetails(book.id)) {
                                BookCard(book: book)
                            }
                            .buttonStyle(.scale)
                        }
                    }
                }
                .contentMargins(.horizontal, Spacing.l, for: .scrollContent)
                .scrollIndicators(.hidden)
            }
        }
        .animation(AppTheme.spring, value: viewModel.selectedCategory)
    }

    private var newReleases: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            SectionHeaderView(title: "New & noteworthy")

            ForEach(viewModel.newest.prefix(4)) { book in
                NavigationLink(value: Route.bookDetails(book.id)) {
                    BookRowView(book: book)
                }
                .buttonStyle(.scale)
            }
        }
        .padding(.horizontal, Spacing.l)
    }
}
