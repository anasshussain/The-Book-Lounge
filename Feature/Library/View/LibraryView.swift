import SwiftUI
//
//  LibraryView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//


struct LibraryView: View {
    @State private var viewModel: LibraryViewModel
    @Environment(SessionState.self) private var session
    @Environment(AppRouter.self) private var router

    init(viewModel: LibraryViewModel) {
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
                    title: "Couldn't load your library",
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
        .navigationTitle("Library")
        .task { await viewModel.load() }
    }

    @ViewBuilder
    private var loadedContent: some View {
        if session.libraryIDs.isEmpty {
            EmptyStateView(
                symbol: "books.vertical",
                title: "Your shelf is empty",
                message: "Books you get will show up here with your reading progress.",
                actionTitle: "Discover books"
            ) {
                router.selectedTab = .discover
            }
        } else {
            let books = viewModel.visibleBooks(
                libraryIDs: session.libraryIDs,
                progress: session.readingProgress
            )

            VStack(spacing: Spacing.s) {
                Picker("Filter", selection: $viewModel.filter) {
                    ForEach(LibraryViewModel.Filter.allCases) { filter in
                        Text(filter.title).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, Spacing.l)

                if books.isEmpty {
                    EmptyStateView(
                        symbol: "book",
                        title: "Nothing here",
                        message: "No books match this filter yet."
                    )
                } else {
                    List {
                        ForEach(books) { book in
                            Button {
                                router.push(.bookDetails(book.id))
                            } label: {
                                BookRowView(book: book, progress: session.progress(for: book.id))
                            }
                            .buttonStyle(.plain)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 6, leading: Spacing.l, bottom: 6, trailing: Spacing.l))
                            .swipeActions {
                                Button("Remove", role: .destructive) {
                                    session.removeFromLibrary(book.id)
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
        }
    }
}
