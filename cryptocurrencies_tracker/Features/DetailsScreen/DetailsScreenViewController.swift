//
//  DetailsScreenViewController.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

import UIKit
import Combine

final class DetailsScreenViewController: UIViewController {
    
    // MARK: - Properties
    
    private let detailView = DetailsScreenView()
    private let viewModel: DetailsScreenViewModel
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initializers
    
    init(viewModel: DetailsScreenViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func loadView() {
        self.view = detailView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = viewModel.cryptoDetails.fullName
        bindViewModel()
    }
    
    // MARK: - Private Methods
    
    private func bindViewModel() {
        viewModel.$cryptoDetails
            .receive(on: DispatchQueue.main)
            .sink { [weak self] details in
                self?.detailView.configure(with: details)
            }
            .store(in: &cancellables)
    }
}
