//
//  FetchUsersUseCase.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Use Case Protocol

protocol FetchUsersUseCaseProtocol {
    func execute() async throws -> [User]
}

// MARK: - Use Case Implementation
// Single responsibility: fetch and return users.
// Business rules live here — sorting, filtering, validation, etc.

final class FetchUsersUseCase: FetchUsersUseCaseProtocol {

    private let repository: UserRepositoryProtocol

    init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> [User] {
        let users = try await repository.fetchUsers()
        // Business rule: return users sorted alphabetically by name
        return users.sorted { $0.name < $1.name }
    }
}
