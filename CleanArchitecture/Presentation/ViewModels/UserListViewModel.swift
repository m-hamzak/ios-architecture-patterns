//
//  UserListViewModel.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Presentation ViewModel (Clean Architecture)
// Depends only on the Use Case — knows nothing about network or data sources.

@MainActor
final class UserListViewModel: ObservableObject {

    // MARK: - State

    @Published private(set) var users: [User] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    // MARK: - Use Case (Dependency Injected)

    private let fetchUsersUseCase: FetchUsersUseCaseProtocol

    // MARK: - Init

    init(fetchUsersUseCase: FetchUsersUseCaseProtocol = FetchUsersUseCase(repository: UserRepository())) {
        self.fetchUsersUseCase = fetchUsersUseCase
    }

    // MARK: - Intent

    func loadUsers() async {
        isLoading = true
        errorMessage = nil

        do {
            users = try await fetchUsersUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
