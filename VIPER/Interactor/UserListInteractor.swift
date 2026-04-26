//
//  UserListInteractor.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

final class UserListInteractor: UserListInteractorProtocol {

    // MARK: - Output

    weak var output: UserListInteractorOutputProtocol?

    // MARK: - Private

    private let baseURL = "https://jsonplaceholder.typicode.com/users"

    // MARK: - UserListInteractorProtocol

    func fetchUsers() async {
        do {
            guard let url = URL(string: baseURL) else { throw URLError(.badURL) }
            let (data, _) = try await URLSession.shared.data(from: url)
            let users = try JSONDecoder().decode([UserEntity].self, from: data)
            await MainActor.run { output?.didFetchUsers(users) }
        } catch {
            await MainActor.run { output?.didFailWithError(error) }
        }
    }
}
