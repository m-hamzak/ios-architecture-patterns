//
//  UserRepository.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Repository Implementation (Data Layer)
// Implements the Domain protocol. Fetches from network and maps DTOs to Domain entities.

final class UserRepository: UserRepositoryProtocol {

    private let networkService: UserNetworkService

    init(networkService: UserNetworkService = UserNetworkService()) {
        self.networkService = networkService
    }

    func fetchUsers() async throws -> [User] {
        let dtos = try await networkService.fetchUsers()
        return dtos.map { $0.toDomain() }
    }
}
