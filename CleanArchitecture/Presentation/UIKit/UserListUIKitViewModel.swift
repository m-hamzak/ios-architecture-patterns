//
//  UserListUIKitViewModel.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - Presentation ViewModel (Clean Architecture — UIKit)
// Depends only on the Use Case — same as the SwiftUI version.
// Uses closures for binding instead of @Published.

final class UserListCleanUIKitViewModel {

    // MARK: - Bindings

    var onUsersUpdated: (([User]) -> Void)?
    var onLoadingChanged: ((Bool) -> Void)?
    var onError: ((String) -> Void)?

    // MARK: - State

    private(set) var users: [User] = [] {
        didSet { onUsersUpdated?(users) }
    }

    private var isLoading: Bool = false {
        didSet { onLoadingChanged?(isLoading) }
    }

    // MARK: - Use Case (Dependency Injected)

    private let fetchUsersUseCase: FetchUsersUseCaseProtocol

    // MARK: - Init

    init(fetchUsersUseCase: FetchUsersUseCaseProtocol = FetchUsersUseCase(repository: UserRepository())) {
        self.fetchUsersUseCase = fetchUsersUseCase
    }

    // MARK: - Intent

    func loadUsers() {
        isLoading = true

        Task { @MainActor in
            do {
                // Use Case applies business rule: users sorted alphabetically
                users = try await fetchUsersUseCase.execute()
            } catch {
                onError?(error.localizedDescription)
            }
            isLoading = false
        }
    }
}
