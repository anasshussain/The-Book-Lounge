import SwiftUI
//
//  SecondaryButton.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

struct SecondaryButton: View {
    let title: String
    var systemImage: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.s) {
                Text(title).font(AppFont.headline)
                if let systemImage {
                    Image(systemName: systemImage).font(.system(size: 15, weight: .semibold))
                }
            }
            .foregroundStyle(AppColors.ink)
            .frame(maxWidth: .infinity, minHeight: 56)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.m, style: .continuous)
                    .strokeBorder(AppColors.ink.opacity(0.2), lineWidth: 1.2)
            )
            .contentShape(RoundedRectangle(cornerRadius: Radius.m, style: .continuous))
        }
        .buttonStyle(.scale)
    }
}

#Preview {
    SecondaryButton(title: "Continue as guest") {}
        .padding()
        .background(AppColors.background)
}
