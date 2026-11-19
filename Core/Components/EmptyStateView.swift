import SwiftUI
//
//  EmptyStateView.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

struct EmptyStateView: View {
    let symbol: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: Spacing.m) {
                    Image(systemName: symbol)
                        .font(.system(size: 44, weight: .light))
                        .foregroundStyle(AppColors.inkTertiary)
                        .padding(.bottom, Spacing.xs)

                    Text(title)
                        .font(AppFont.title)
                        .foregroundStyle(AppColors.ink)
                        .multilineTextAlignment(.center)

                    Text(message)
                        .font(AppFont.body)
                        .foregroundStyle(AppColors.inkSecondary)
                        .multilineTextAlignment(.center)

                    if let actionTitle, let action {
                        PrimaryButton(title: actionTitle, systemImage: nil, action: action)
                            .frame(maxWidth: 240)
                            .padding(.top, Spacing.s)
                    }
                }
                .padding(Spacing.xl)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }

        #Preview {
            EmptyStateView(
                symbol: "heart",
                title: "No favorites yet",
                message: "Tap the heart on any book to save it here.",
                actionTitle: "Discover books"
            ) {}
        }
