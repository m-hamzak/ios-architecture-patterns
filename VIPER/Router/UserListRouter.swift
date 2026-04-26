//
//  UserListRouter.swift
//  ios-architecture-patterns
//
//  Created by Hamza Khalid on 26/04/2026.
//

import UIKit

final class UserListRouter: UserListRouterProtocol {

    // MARK: - Module Builder

    static func createModule() -> UIViewController {
        let view = UserListViewController()
        let presenter = UserListPresenter()
        let interactor = UserListInteractor()
        let router = UserListRouter()

        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter

        return view
    }

    // MARK: - Navigation

    func navigateToUserDetail(_ user: UserEntity, from view: UserListViewProtocol) {
        guard let viewController = view as? UIViewController else { return }
        // Navigate to user detail screen
        // let detailVC = UserDetailRouter.createModule(with: user)
        // viewController.navigationController?.pushViewController(detailVC, animated: true)
        print("Navigate to detail for user: \(user.name)")
    }
}
