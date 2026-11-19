import SwiftUI
//
//  PrimaryButton.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//


struct PrimaryButton: View {
    let title: String
    var systemImage: String? = "arrow.right"
    var isLoading: Bool = false
    let action: () -> Void
    
    
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.s){
                if isLoading {
                    ProgressView().tint(.white)
                }else{
                    Text(title).font(AppFont.headline)
                    if let systemImage {
                        Image(systemName: systemImage).font(.system(size: 15, weight: .semibold))
                    }
                }
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(AppColors.ink, in: RoundedRectangle(cornerRadius: Radius.m, style: .continuous))
        }
        .buttonStyle(.scale)
        .disabled(isLoading)
    }
}
#Preview {
    VStack {
        PrimaryButton(title: "Let's go") {}
             PrimaryButton(title: "Loading", isLoading: true) {}
    }
    .padding()
    .background(AppColors.background)
}
