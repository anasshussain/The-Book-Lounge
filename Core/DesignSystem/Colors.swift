import SwiftUI
//
//  Colors.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

enum AppColors {
    static let background = Color(hex: 0xFAF7F0)
    static let surface = Color.white
    static let surfaceMuted = Color(hex: 0xF1ECE1)

    static let ink = Color(hex: 0x141414)
    static let inkSecondary = Color(hex: 0x6B665E)
    static let inkTertiary = Color(hex: 0xA39E94)

    static let accent = Color(hex: 0xF04E23)
    static let gold = Color(hex: 0xE8A23B)
    static let sage = Color(hex: 0xA9B9A1)
    static let blush = Color(hex: 0xF2B8D2)
    static let cream = Color(hex: 0xF7EFD2)

    static let stroke = Color.black.opacity(0.08)
}
