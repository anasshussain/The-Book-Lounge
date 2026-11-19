//
//  OnboardingView.swift
//  The Book Lounge
//
//  Created by Anas Hussain on 17/11/2026.
//

import SwiftUI
import UIKit

struct OnboardingView: View {
    @Environment(AppState.self) private var appState

    private struct Placement: Identifiable {
        let book: Book
        let x: CGFloat
        let y: CGFloat
        let width: CGFloat
        let rotation: Double
        let delay: Double
        var id: String { book.id }
    }

    private let placements: [Placement] = [
        Placement(book: .decor("Atlas of Human Kindness", "", 0xA9B9A1, 0x2B3A2F, "camera.macro"),
                  x: 0.76, y: 0.13, width: 0.26, rotation: 6, delay: 0.1),
        Placement(book: .decor("The Midnight Library", "", 0x1A1A1A, 0xE8A23B, "moon.fill"),
                  x: 0.24, y: 0.40, width: 0.23, rotation: -6, delay: 0.25),
        Placement(book: .decor("A Brighter You", "", 0xF7EFD2, 0xF04E23, "sun.max"),
                  x: 0.83, y: 0.42, width: 0.22, rotation: 5, delay: 0.4),
        Placement(book: .decor("Small Habits, Big Changes", "", 0xF2B8D2, 0x5A1F3A, "leaf"),
                  x: 0.15, y: 0.64, width: 0.21, rotation: -5, delay: 0.55),
        Placement(book: .decor("Notes for a Calmer Mind", "", 0xF04E23, 0xFFE9D6, "mountain.2"),
                  x: 0.85, y: 0.67, width: 0.22, rotation: -4, delay: 0.7)
    ]

    var body: some View {
        VStack(spacing: 0) {
            hero
            textBlock
        }
        .screenBackground()
    }

    private var hero: some View {
        GeometryReader { proxy in
            let w = proxy.size.width
            let h = proxy.size.height

            ZStack {
                heroImage
                    .frame(width: w * 0.68, height: h * 0.62)
                    .position(x: w * 0.5, y: h * 0.6)

                ForEach(placements) { item in
                    FloatingBookView(
                        book: item.book,
                        width: w * item.width,
                        rotation: item.rotation,
                        delay: item.delay
                    )
                    .position(x: w * item.x, y: h * item.y)
                }

                tagline
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding(.leading, Spacing.l)
                    .padding(.top, Spacing.xl)
            }
        }
    }

    @ViewBuilder
    private var heroImage: some View {
        if UIImage(named: "onboarding_hero") != nil {
            Image("onboarding_hero")
                .resizable()
                .scaledToFit()
                .fadeIn(delay: 0.2)
        } else {
            Image(systemName: "books.vertical.fill")
                .font(.system(size: 110))
                .foregroundStyle(AppColors.accent)
                .fadeIn(delay: 0.2)
        }
    }

    private var tagline: some View {
        VStack(alignment: .leading, spacing: 0.1) {
            Text("Different\nstories.\nBrighter\ndays.")
                .font(AppFont.handwritten(24))
                .foregroundStyle(AppColors.ink)
                .lineSpacing(2)

            Capsule()
                .fill(AppColors.ink)
                .frame(width: 44, height: 1)
        }
        .fadeIn()
    }

    private var textBlock: some View {
        VStack(spacing: Spacing.m) {
            Text("People\nwho read")
                .font(AppFont.display(44))
                .multilineTextAlignment(.center)
                .foregroundStyle(AppColors.ink)
                .fadeIn(delay: 0.3)

            VStack(spacing: 4) {
                Text("live different lives.")
                    .font(AppFont.handwritten(26))
                    .foregroundStyle(AppColors.gold)
                Capsule()
                    .fill(AppColors.gold)
                    .frame(width: 190, height: 2.5)
            }
            .fadeIn(delay: 0.45)

            Text("See how many people are inspired\nby the books you read.")
                .font(AppFont.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(AppColors.inkSecondary)
                .fadeIn(delay: 0.55)

            PrimaryButton(title: "Let's go") {
                withAnimation { appState.completeOnboarding() }
            }
            .padding(.top, Spacing.s)
            .fadeIn(delay: 0.65)
        }
        .padding(.horizontal, Spacing.l)
        .padding(.bottom, Spacing.m)
    }
}

private extension Book {
    static func decor(_ title: String, _ author: String, _ background: UInt32, _ accent: UInt32, _ symbol: String) -> Book {
        Book(
            id: title,
            title: title,
            author: author,
            summary: "",
            category: .fiction,
            price: 0,
            rating: 0,
            ratingsCount: 0,
            pageCount: 0,
            publishedYear: 2024,
            isFeatured: false,
            cover: BookCover(background: background, accent: accent, symbol: symbol)
        )
    }
}

#Preview {
    OnboardingView()
        .environment(AppState())
}
