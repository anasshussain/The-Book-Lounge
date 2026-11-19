import Foundation
//
//  Users.swift
//  The Book Lounge
//
//  Created by Nest on 17/11/2026.
//

struct User: Identifiable, Codable, Hashable, Sendable {
    let id: String
    var name: String
    var email: String
    let joinedAt: Date
    
    
    var firstName: String {
        name.split(separator: " ").first.map(String.init) ?? name
    }
    var initial: String {
        name.first.map {String($0).uppercased()} ?? "B"
    }
}
