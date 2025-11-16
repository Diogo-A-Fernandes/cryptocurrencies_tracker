//
//  AppDelegate.swift
//  cryptocurrencies_tracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    // MARK: - Properties
    
    var window: UIWindow?
    private var appCoordinator: Coordinator?
    
    // MARK: - UIApplicationDelegate
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            let window = UIWindow(windowScene: windowScene)
            self.window = window
            
            let coordinator = AppCoordinator(window: window)
            self.appCoordinator = coordinator
            coordinator.start()
        }
        
        return true
    }
}


