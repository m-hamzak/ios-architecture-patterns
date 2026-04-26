//
//  UserRepositoryProtocol.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Repository Protocol (Domain Layer)
// Defined in Domain — implemented in Data.
// The domain doesn't care HOW users are fetched (network, cache, mock).

protocol UserRepositoryProtocol {
    func fetchUsers() async throws -> [User]
}
