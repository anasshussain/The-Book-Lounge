import SwiftUI
import Foundation
//
//  BookCoverView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct BookCoverView: View {
    let book: Book
    var cornerRadius: CGFloat = 6

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width

            ZStack(alignment: .topLeading) {
                Color(hex: book.cover.background)

                Rectangle()
                    .fill(.black.opacity(0.14))
                    .frame(width: width * 0.06)

                VStack(alignment: .leading, spacing: width * 0.05) {
                    Image(systemName: book.cover.symbol)
                        .font(.system(size: width * 0.17, weight: .semibold))

                    Text(book.title)
                        .font(.system(size: width * 0.115, weight: .bold, design: .serif))
                        .lineLimit(4)
                        .minimumScaleFactor(0.6)
                        .multilineTextAlignment(.leading)

                    Spacer(minLength: 0)

                    Text(book.author.uppercased())
                        .font(.system(size: width * 0.06, weight: .semibold))
                        .lineLimit(2)
                        .minimumScaleFactor(0.7)
                }
                .foregroundStyle(Color(hex: book.cover.accent))
                .padding(.leading, width * 0.15)
                .padding(.trailing, width * 0.08)
                .padding(.vertical, width * 0.1)
            }
        }
        .aspectRatio(2.0 / 3.0, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .shadow(color: .black.opacity(0.18), radius: 8, x: 2, y: 5)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(book.title) by \(book.author)")
    }
}

#if DEBUG
#Preview {
    BookCoverView(book: .sample)
        .frame(width: 180)
        .padding(40)
        .background(AppColors.background)
}
#endif
