//
//  UserListProtocols.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import UIKit

// MARK: - View Protocol
// The View is passive — it only displays what the Presenter tells it to.

protocol UserListViewProtocol: AnyObject {
    func showUsers(_ users: [UserEntity])
    func showLoading()
    func hideLoading()
    func showError(_ message: String)
}

// MARK: - Presenter Protocol
// The Presenter receives user actions from the View and formats data for display.

protocol UserListPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didSelectUser(_ user: UserEntity)
}

// MARK: - Interactor Protocol
// The Interactor contains all business logic and data fetching.

protocol UserListInteractorProtocol: AnyObject {
    func fetchUsers() async
}

// MARK: - Interactor Output Protocol
// Callback from Interactor back to Presenter.

protocol UserListInteractorOutputProtocol: AnyObject {
    func didFetchUsers(_ users: [UserEntity])
    func didFailWithError(_ error: Error)
}

// MARK: - Router Protocol
// The Router handles navigation.

protocol UserListRouterProtocol: AnyObject {
    static func createModule() -> UIViewController
    func navigateToUserDetail(_ user: UserEntity, from view: UserListViewProtocol)
}
