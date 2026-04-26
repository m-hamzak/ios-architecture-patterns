//
//  UserNetworkService.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Network DTO
// Decodable model lives in Data layer — not in Domain.

struct UserDTO: Decodable {
    let id: Int
    let name: String
    let email: String
    let username: String

    func toDomain() -> User {
        User(id: id, name: name, email: email, username: username)
    }
}

// MARK: - Network Service

final class UserNetworkService {

    private let baseURL = "https://jsonplaceholder.typicode.com/users"

    func fetchUsers() async throws -> [UserDTO] {
        guard let url = URL(string: baseURL) else { throw URLError(.badURL) }
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode([UserDTO].self, from: data)
    }
}
