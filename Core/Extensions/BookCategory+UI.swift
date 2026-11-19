import SwiftUI
//
//  BookCategory+UI.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

extension BookCategory {
    var tint: Color {
        switch self {
        case .finance: Color(hex: 0xF6E3B0)
        case .business: Color(hex: 0xCFE0F4)
        case .selfGrowth: Color(hex: 0xD5E6CB)
        case .psychology: Color(hex: 0xF2C9DC)
        case .productivity: Color(hex: 0xFAD9C7)
        case .fiction: Color(hex: 0xE0D6F4)
        }
    }
}
