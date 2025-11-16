//
//  AppCoordinator.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/14/25.
//

import UIKit

final class AppCoordinator: Coordinator {
    
    // MARK: - Properties
    
    var navigationController: UINavigationController
    private let window: UIWindow
    private let webSocketService: BinanceWebSocketServiceProtocol
    
    // MARK: - Initialization
    
    init(window: UIWindow, webSocketService: BinanceWebSocketServiceProtocol = DefaultBinanceWebSocketService()) {
        self.window = window
        self.navigationController = UINavigationController()
        self.webSocketService = webSocketService
    }
    
    // MARK: - Coordinator
    
    func start() {
        let homeViewModel = HomeScreenViewModel(webSocketService: webSocketService)
        let homeVC = HomeScreenViewController(viewModel: homeViewModel)
        
        homeVC.onSelectCrypto = { [weak self, weak homeViewModel = homeViewModel] homeModel in
            guard let self = self, let homeVM = homeViewModel else { return }
            self.showDetails(for: homeModel, homeViewModel: homeVM)
        }
        
        navigationController.setViewControllers([homeVC], animated: false)
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    // MARK: - Navigation
    
    private func showDetails(for model: CryptoHomeScreenModel, homeViewModel: HomeScreenViewModel) {
        guard let dto = homeViewModel.dto(for: model.symbol) else { return }
        let detailsVM = DetailsScreenViewModel(homeModel: model, dto: dto, homeViewModel: homeViewModel)
        let detailsVC = DetailsScreenViewController(viewModel: detailsVM)
        navigationController.pushViewController(detailsVC, animated: true)
    }
}
