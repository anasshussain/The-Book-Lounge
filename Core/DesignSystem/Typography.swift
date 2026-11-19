import SwiftUI

//
//  Typography.swift
//  The Book Lounge
//
//  Created by Anas on 17/11/2026.
//

enum AppFont {
    static let largeTitle = Font.system(.largeTitle, design: .serif, weight: .bold)
    static let title = Font.system(.title2, design: .serif, weight: .bold)
    static let headline = Font.system(.headline, design: .default, weight: .semibold)
    static let body = Font.system(.subheadline, design: .default, weight: .semibold)
    static let callout = Font.system(.callout, design: .default, weight: .regular)
    static let caption = Font.system(.caption, design: .default, weight: .medium)
    
    static func display(_ size: CGFloat) -> Font {
        .system(size: size, weight: .bold, design: .serif)
    }
        
    static func handwritten(_ size: CGFloat) -> Font {
        .custom("BradleyHandITCTT-Bold", size: size, relativeTo: .title3)
    }
}
