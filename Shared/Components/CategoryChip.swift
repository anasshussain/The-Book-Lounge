import SwiftUI
//
//  CategoryChip.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct CategoryChip: View {
    let title: String
    var systemImage: String? = nil
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let systemImage {
                    Image(systemName: systemImage).font(.system(size: 13, weight: .semibold))
                }
                Text(title).font(AppFont.caption)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .foregroundStyle(isSelected ? Color.white : AppColors.ink)
            .background(isSelected ? AppColors.ink : AppColors.surface, in: Capsule())
            .overlay(Capsule().strokeBorder(AppColors.stroke, lineWidth: 1))
        }
        .buttonStyle(.scale)
        .animation(AppTheme.spring, value: isSelected)
    }
}

#Preview {
    HStack {
        CategoryChip(title: "Finance", systemImage: "banknote", isSelected: true) {}
        CategoryChip(title: "Fiction", systemImage: "book.closed", isSelected: false) {}
    }
    .padding()
}
