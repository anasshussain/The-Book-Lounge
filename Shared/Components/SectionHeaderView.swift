import SwiftUI
//
//  SectionHeaderView.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct SectionHeaderView: View {
    let title: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(AppFont.title)
                .foregroundStyle(AppColors.ink)

            Spacer()

            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(AppFont.caption)
                    .foregroundStyle(AppColors.accent)
            }
        }
        .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    SectionHeaderView(title: "Trending now", actionTitle: "See all") {}
        .padding()
}
