import SwiftUI
//
//  BookRowView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct BookRowView: View {
    let book: Book
    var progress: Double? = nil

    var body: some View {
        HStack(spacing: Spacing.m) {
            BookCoverView(book: book, cornerRadius: 4)
                .frame(width: 64)

            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text(book.title)
                    .font(AppFont.headline)
                    .foregroundStyle(AppColors.ink)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(book.author)
                    .font(AppFont.body)
                    .foregroundStyle(AppColors.inkSecondary)
                    .lineLimit(1)

                if let progress {
                    VStack(alignment: .leading, spacing: 4) {
                        ProgressView(value: progress)
                            .tint(AppColors.accent)
                        Text(progress >= 1 ? "Finished" : "\(Int(progress * 100))% read")
                            .font(AppFont.caption)
                            .foregroundStyle(AppColors.inkTertiary)
                    }
                    .padding(.top, 2)
                } else {
                    HStack(spacing: Spacing.s) {
                        RatingView(rating: book.rating)
                        Text("·").foregroundStyle(AppColors.inkTertiary)
                        Text(Formatters.price(book.price))
                            .font(AppFont.caption)
                            .foregroundStyle(AppColors.ink)
                    }
                }
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(AppColors.inkTertiary)
        }
        .padding(Spacing.m)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardStyle(radius: Radius.m)
        .contentShape(Rectangle())
    }
}

#if DEBUG
#Preview {
    VStack {
        BookRowView(book: .sample)
        BookRowView(book: .sample, progress: 0.4)
    }
    .padding()
    .background(AppColors.background)
}
#endif
