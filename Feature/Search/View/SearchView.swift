import SwiftUI
//
//  SearchView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct SearchView: View {
    @State private var viewModel: SearchViewModel
    @FocusState private var isFocused: Bool

    init(viewModel: SearchViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: Spacing.m) {
            searchField
            content
        }
        .padding(.top, Spacing.s)
        .screenBackground()
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
        .task(id: viewModel.query) { await viewModel.performSearch() }
        .onAppear { isFocused = true }
    }

    private var searchField: some View {
        HStack(spacing: Spacing.s) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppColors.inkTertiary)

            TextField("Title, author or category", text: $viewModel.query)
                .font(AppFont.callout)
                .foregroundStyle(AppColors.ink)
                .focused($isFocused)
                .submitLabel(.search)
                .autocorrectionDisabled()

            if !viewModel.query.isEmpty {
                Button {
                    viewModel.query = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(AppColors.inkTertiary)
                }
                .accessibilityLabel("Clear search")
            }
        }
        .padding(.horizontal, Spacing.m)
        .frame(minHeight: 52)
        .cardStyle(radius: Radius.m)
        .padding(.horizontal, Spacing.l)
    }

    @ViewBuilder
    private var content: some View {
        if !viewModel.hasQuery {
            suggestions
        } else {
            switch viewModel.state {
            case .idle, .loading:
                LoadingView(message: "Searching…")
            case .failed(let message):
                EmptyStateView(symbol: "exclamationmark.triangle", title: "Search failed", message: message)
            case .loaded:
                if viewModel.results.isEmpty {
                    EmptyStateView(
                        symbol: "text.magnifyingglass",
                        title: "No results",
                        message: "Nothing matched “\(viewModel.query)”. Try a different title or author."
                    )
                } else {
                    results
                }
            }
        }
    }

    private var suggestions: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            Text("Try searching for")
                .font(AppFont.caption)
                .foregroundStyle(AppColors.inkSecondary)

            FlowLayout(spacing: Spacing.s) {
                ForEach(viewModel.suggestions, id: \.self) { suggestion in
                    CategoryChip(title: suggestion, isSelected: false) {
                        viewModel.query = suggestion
                    }
                }
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Spacing.l)
    }

    private var results: some View {
        ScrollView {
            LazyVStack(spacing: Spacing.m) {
                ForEach(viewModel.results) { book in
                    NavigationLink(value: Route.bookDetails(book.id)) {
                        BookRowView(book: book)
                    }
                    .buttonStyle(.scale)
                }
            }
            .padding(.horizontal, Spacing.l)
            .padding(.bottom, Spacing.xl)
        }
        .scrollDismissesKeyboard(.interactively)
        .scrollIndicators(.hidden)
    }
}

private struct FlowLayout: Layout {
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var usedWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            usedWidth = max(usedWidth, x - spacing)
        }
        return CGSize(width: usedWidth, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
