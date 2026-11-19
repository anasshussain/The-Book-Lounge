import SwiftUI
//
//  BookDetailView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct BookDetailsView: View {
    @State private var viewModel: BookDetailsViewModel
    @Environment(FavoritesState.self) private var favorites
    @Environment(SessionState.self) private var session

    init(viewModel: BookDetailsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                LoadingView()
            case .failed(let message):
                EmptyStateView(
                    symbol: "book.closed",
                    title: "Book unavailable",
                    message: message,
                    actionTitle: "Try again"
                ) {
                    Task { await viewModel.load() }
                }
            case .loaded:
                if let book = viewModel.book {
                    detail(book)
                }
            }
        }
        .screenBackground()
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                if let book = viewModel.book {
                    ShareLink(item: "\(book.title) by \(book.author)")

                    Button {
                        favorites.toggle(book.id)
                    } label: {
                        let isFavorite = favorites.contains(book.id)
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundStyle(isFavorite ? AppColors.accent : AppColors.ink)
                            .symbolEffect(.bounce, value: isFavorite)
                    }
                    .accessibilityLabel(favorites.contains(book.id) ? "Remove from favorites" : "Add to favorites")
                    .sensoryFeedback(.impact(flexibility: .soft), trigger: favorites.contains(book.id))
                }
            }
        }
        .task { await viewModel.load() }
    }

    // MARK: Detail content
    private func detail(_ book: Book) -> some View {
        ScrollView {
            VStack(spacing: Spacing.l) {
                hero(book)
                titleBlock(book)
                metaRow(book)
                about(book)
            }
            .padding(.horizontal, Spacing.l)
            .padding(.bottom, Spacing.xl)
        }
        .scrollIndicators(.hidden)
        .safeAreaInset(edge: .bottom) { actionBar(book) }
    }

    private func hero(_ book: Book) -> some View {
        BookCoverView(book: book, cornerRadius: 8)
            .frame(width: 190)
            .padding(.vertical, Spacing.xl)
            .frame(maxWidth: .infinity)
            .background(
                Color(hex: book.cover.background).opacity(0.16),
                in: RoundedRectangle(cornerRadius: Radius.xl, style: .continuous)
            )
            .fadeIn()
    }

    private func titleBlock(_ book: Book) -> some View {
        VStack(spacing: Spacing.xs) {
            Text(book.title)
                .font(AppFont.largeTitle)
                .foregroundStyle(AppColors.ink)
                .multilineTextAlignment(.center)

            Text("by \(book.author)")
                .font(AppFont.callout)
                .foregroundStyle(AppColors.inkSecondary)

            Label(book.category.title, systemImage: book.category.symbol)
                .font(AppFont.caption)
                .foregroundStyle(AppColors.ink)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(book.category.tint, in: Capsule())
                .padding(.top, Spacing.xs)
        }
        .frame(maxWidth: .infinity)
        .fadeIn(delay: 0.1)
    }

    private func metaRow(_ book: Book) -> some View {
        HStack(spacing: 0) {
            metaItem(value: Formatters.rating(book.rating), label: "\(Formatters.compact(book.ratingsCount)) ratings")
            Divider().frame(height: 32)
            metaItem(value: "\(book.pageCount)", label: "Pages")
            Divider().frame(height: 32)
            metaItem(value: String(book.publishedYear), label: "Published")
        }
        .padding(.vertical, Spacing.m)
        .cardStyle(radius: Radius.m)
        .fadeIn(delay: 0.2)
    }

    private func metaItem(value: String, label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(AppFont.headline)
                .foregroundStyle(AppColors.ink)
            Text(label)
                .font(AppFont.caption)
                .foregroundStyle(AppColors.inkSecondary)
        }
        .frame(maxWidth: .infinity)
    }

    private func about(_ book: Book) -> some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text("About this book")
                .font(AppFont.title)
                .foregroundStyle(AppColors.ink)

            Text(book.summary)
                .font(AppFont.callout)
                .foregroundStyle(AppColors.inkSecondary)
                .lineSpacing(4)
                .lineLimit(viewModel.isDescriptionExpanded ? nil : 4)

            Button(viewModel.isDescriptionExpanded ? "Show less" : "Read more") {
                withAnimation(AppTheme.spring) {
                    viewModel.isDescriptionExpanded.toggle()
                }
            }
            .font(AppFont.caption)
            .foregroundStyle(AppColors.accent)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fadeIn(delay: 0.3)
    }

    // MARK: Bottom action bar
    private func actionBar(_ book: Book) -> some View {
        let isOwned = session.isInLibrary(book.id)
        let progress = session.progress(for: book.id)

        return HStack(spacing: Spacing.m) {
            VStack(alignment: .leading, spacing: 2) {
                Text(isOwned ? "In your library" : "Price")
                    .font(AppFont.caption)
                    .foregroundStyle(AppColors.inkSecondary)
                Text(isOwned ? "\(Int(progress * 100))% read" : Formatters.price(book.price))
                    .font(AppFont.title)
                    .foregroundStyle(AppColors.ink)
            }

            PrimaryButton(
                title: isOwned ? (progress >= 1 ? "Read again" : "Continue reading") : "Get book",
                systemImage: isOwned ? "book" : "plus"
            ) {
                if isOwned {
                    // Demo: asli reader nahi hai, isliye har tap par 10% progress badhta hai.
                    session.updateProgress(for: book.id, to: progress >= 1 ? 0 : progress + 0.1)
                } else {
                    session.addToLibrary(book.id)
                }
            }
        }
        .padding(.horizontal, Spacing.l)
        .padding(.vertical, Spacing.m)
        .background(.bar)
        .sensoryFeedback(.success, trigger: isOwned)
    }
}
