import SwiftUI
//
//  BookCards.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct BookCard: View {
    let book: Book

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            BookCoverView(book: book)
                .frame(width: 140)

            Text(book.title)
                .font(AppFont.headline)
                .foregroundStyle(AppColors.ink)
                .lineLimit(2, reservesSpace: true)
                .multilineTextAlignment(.leading)

            Text(book.author)
                .font(AppFont.caption)
                .foregroundStyle(AppColors.inkSecondary)
                .lineLimit(1)

            HStack {
                RatingView(rating: book.rating)
                Spacer(minLength: 0)
                Text(Formatters.price(book.price))
                    .font(AppFont.caption)
                    .foregroundStyle(AppColors.ink)
            }
        }
        .frame(width: 140)
    }
}

#if DEBUG
#Preview {
    BookCard(book: .sample)
        .padding()
        .background(AppColors.background)
}
#endif
