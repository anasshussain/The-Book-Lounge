import SwiftUI
//
//  FeaturedBookView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//


struct FeaturedBooksView: View {
    let books: [Book]

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: Spacing.m) {
                ForEach(books) { book in
                    NavigationLink(value: Route.bookDetails(book.id)) {
                        FeaturedCard(book: book)
                    }
                    .buttonStyle(.scale)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.viewAligned)
        .contentMargins(.horizontal, Spacing.l, for: .scrollContent)
        .scrollIndicators(.hidden)
    }
}

private struct FeaturedCard: View {
    let book: Book

    var body: some View {
        HStack(spacing: Spacing.m) {
            VStack(alignment: .leading, spacing: Spacing.s) {
                Text(book.category.title.uppercased())
                    .font(AppFont.caption)
                    .tracking(1)
                    .foregroundStyle(AppColors.inkSecondary)

                Text(book.title)
                    .font(AppFont.title)
                    .foregroundStyle(AppColors.ink)
                    .lineLimit(3)
                    .minimumScaleFactor(0.8)
                    .multilineTextAlignment(.leading)

                Text(book.author)
                    .font(AppFont.body)
                    .foregroundStyle(AppColors.inkSecondary)
                    .lineLimit(1)

                Spacer(minLength: 0)

                HStack(spacing: Spacing.s) {
                    RatingView(rating: book.rating)
                    Text(Formatters.price(book.price))
                        .font(AppFont.caption)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(AppColors.ink, in: Capsule())
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            BookCoverView(book: book)
                .frame(width: 110)
                .rotationEffect(.degrees(4))
        }
        .padding(Spacing.m)
        .frame(width: 320, height: 200)
        .background(
            Color(hex: book.cover.background).opacity(0.16),
            in: RoundedRectangle(cornerRadius: Radius.xl, style: .continuous)
        )
    }
}

#if DEBUG
#Preview {
    FeaturedBooksView(books: [.sample])
        .background(AppColors.background)
}
#endif
