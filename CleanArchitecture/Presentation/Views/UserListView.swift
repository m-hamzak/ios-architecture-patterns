//
//  UserListView.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import SwiftUI

// MARK: - Presentation View (Clean Architecture)
// The View depends on the ViewModel only — completely unaware of Use Cases, Repository, or Network.

struct UserListView: View {

    @StateObject private var viewModel = UserListViewModel()

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Users")
                .task { await viewModel.loadUsers() }
        }
    }

    // MARK: - Content

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            ProgressView("Loading users...")
        } else if let error = viewModel.errorMessage {
            errorView(message: error)
        } else {
            userList
        }
    }

    private var userList: some View {
        List(viewModel.users, id: \.id) { user in
            VStack(alignment: .leading, spacing: 4) {
                Text(user.name)
                    .font(.headline)
                Text(user.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)
        }
        .listStyle(.plain)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundStyle(.red)
            Text(message)
                .multilineTextAlignment(.center)
            Button("Retry") {
                Task { await viewModel.loadUsers() }
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}
