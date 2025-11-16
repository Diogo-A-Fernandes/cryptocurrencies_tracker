//
//  HomeScreenViewController.swift
//  cryptocurrencies_tracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit
import Combine

final class HomeScreenViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    
    // MARK: - Properties
    
    let homeView = HomeScreenView()
    let viewModel: HomeScreenViewModel
    private var cancellables = Set<AnyCancellable>()
    
    var onSelectCrypto: ((CryptoHomeScreenModel) -> Void)?
    
    // MARK: - Initialization
    
    init(viewModel: HomeScreenViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func loadView() {
        self.view = homeView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
        setupCollectionView()
        self.title = "Crypto Tracker"
    }
    
    // MARK: - Setup Methods
    
    private func setupCollectionView() {
        homeView.cryptoCollectionView.dataSource = self
        homeView.cryptoCollectionView.delegate = self
    }
    
    private func setupBindings() {
        viewModel.$cryptos
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.homeView.cryptoCollectionView.reloadData()
            }
            .store(in: &cancellables)
    }
    
    // MARK: - UICollectionViewDataSource
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.cryptos.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CryptoViewCell.reuseIdentifier,
            for: indexPath
        ) as? CryptoViewCell else {
            return UICollectionViewCell()
        }
        
        cell.configure(with: viewModel.cryptos[indexPath.item])
        return cell
    }
    
    // MARK: - UICollectionViewDelegate
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let homeModel = viewModel.cryptos[indexPath.item]
        onSelectCrypto?(homeModel)
    }
}
