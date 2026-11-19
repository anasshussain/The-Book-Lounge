import SwiftUI
//
//  View+Extensions.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

extension View {
    func cardStyle(radius: CGFloat = Radius.l) -> some View {
        modifier(CardStyle(radius: radius))
    }
    func screenBackground() -> some View {
        modifier(ScreenBackground())
    }
    func faceIn(delay: Double = 0) -> some View {
        modifier(FadeInModifier(delay: delay))
    }
}
