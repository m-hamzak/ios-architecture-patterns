//
//  UserListUIKitViewModel.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

// MARK: - MVVM ViewModel (UIKit)
// Uses closures for data binding instead of @Published — no SwiftUI dependency.
// The ViewController observes state changes via these callbacks.

final class UserListUIKitViewModel {

    // MARK: - Bindings (closure-based, UIKit-compatible)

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

    // MARK: - Dependencies

    private let service: UserServiceProtocol

    // MARK: - Init

    init(service: UserServiceProtocol = UserService()) {
        self.service = service
    }

    // MARK: - Intent

    func fetchUsers() {
        isLoading = true

        Task { @MainActor in
            do {
                users = try await service.fetchUsers()
            } catch {
                onError?(error.localizedDescription)
            }
            isLoading = false
        }
    }
}
