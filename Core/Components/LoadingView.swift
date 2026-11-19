import SwiftUI
//
//  LoadingView.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

struct LoadingView: View {
    var message: String = "Loading..."
    
    
    var body: some View {
        VStack(spacing: Spacing.m) {
            ProgressView()
                .controlSize(.large)
                .tint(AppColors.accent)
            Text(message)
                .font(AppFont.body)
                .foregroundStyle(AppColors.inkSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
    }
}
#Preview {
    LoadingView(message: "Opening the lounge...")
}
