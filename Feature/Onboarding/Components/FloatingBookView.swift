import SwiftUI
//
//  FloatingBookView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//


struct FloatingBookView: View {

    let book: Book
    let width: CGFloat
    let rotation: Double
    let delay: Double

    @State private var isFloating = false
    @State private var isVisible = false

    var body: some View {
        BookCoverView(book: book, cornerRadius: 4)
            .frame(width: width)
            .rotationEffect(.degrees(rotation))
            .offset(y: isFloating ? -5 : 5)
            .opacity(isVisible ? 1 : 0)
            .animation(
                .easeInOut(duration: 2.6)
                    .repeatForever(autoreverses: true)
                    .delay(delay),
                value: isFloating
            )
            .onAppear {
                withAnimation(.easeIn(duration: 0.6).delay(delay)) {
                    isVisible = true
                }

                isFloating = true
            }
            .accessibilityHidden(true)
    }
}

