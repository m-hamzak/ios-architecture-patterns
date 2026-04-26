//
//  User.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Domain Entity
// Pure Swift model — no UIKit, no Codable, no framework dependencies.
// The Domain layer knows nothing about the outside world.

struct User {
    let id: Int
    let name: String
    let email: String
    let username: String
}
