import SwiftUI
//
//  RatingView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct RatingView: View {
    let rating: Double
    var count: Int? = nil

    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: "star.fill")
                .font(.system(size: 11))
                .foregroundStyle(AppColors.gold)

            Text(Formatters.rating(rating))
                .font(AppFont.caption)
                .foregroundStyle(AppColors.ink)

            if let count {
                Text("(\(Formatters.compact(count)))")
                    .font(AppFont.caption)
                    .foregroundStyle(AppColors.inkTertiary)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Rated \(Formatters.rating(rating)) out of 5")
    }
}

#Preview {
    RatingView(rating: 4.7, count: 98_400)
        .padding()
}
