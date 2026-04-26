//
//  UserListPresenter.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import Foundation

final class UserListPresenter: UserListPresenterProtocol {

    // MARK: - References

    weak var view: UserListViewProtocol?
    var interactor: UserListInteractorProtocol?
    var router: UserListRouterProtocol?

    // MARK: - UserListPresenterProtocol

    func viewDidLoad() {
        view?.showLoading()
        Task { await interactor?.fetchUsers() }
    }

    func didSelectUser(_ user: UserEntity) {
        guard let view else { return }
        router?.navigateToUserDetail(user, from: view)
    }
}

// MARK: - UserListInteractorOutputProtocol

extension UserListPresenter: UserListInteractorOutputProtocol {

    func didFetchUsers(_ users: [UserEntity]) {
        view?.hideLoading()
        view?.showUsers(users)
    }

    func didFailWithError(_ error: Error) {
        view?.hideLoading()
        view?.showError(error.localizedDescription)
    }
}
