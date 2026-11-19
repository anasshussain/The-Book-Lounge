import SwiftUI
//
//  CategoryCard.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct CategoryCard: View {
    let category: BookCategory
    let count: Int

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Image(systemName: category.symbol)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(AppColors.ink)
                .frame(width: 44, height: 44)
                .background(.white.opacity(0.7), in: Circle())

            Spacer(minLength: 0)

            Text(category.title)
                .font(AppFont.headline)
                .foregroundStyle(AppColors.ink)

            Text("\(count) \(count == 1 ? "book" : "books")")
                .font(AppFont.caption)
                .foregroundStyle(AppColors.inkSecondary)
        }
        .padding(Spacing.m)
        .frame(maxWidth: .infinity, minHeight: 130, alignment: .leading)
        .background(category.tint, in: RoundedRectangle(cornerRadius: Radius.l, style: .continuous))
    }
}

#Preview {
    CategoryCard(category: .finance, count: 3)
        .padding()
        .frame(width: 200)
}
