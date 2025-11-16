//
//  Coordinator.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/14/25.
//

import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    func start()
}
