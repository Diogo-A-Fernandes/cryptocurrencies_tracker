//
//  HomeScreenView.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit

class HomeScreenView: UIView {
    
    // MARK: - Properties
    
    var cryptoCollectionView: GridCollectionView = GridCollectionView()
    
    // MARK: - Initializers
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpLayout()
        self.backgroundColor = .white
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    // MARK: - Layout
    
    private func setUpLayout() {
        addSubview(cryptoCollectionView)
        
        NSLayoutConstraint.activate([
            cryptoCollectionView.topAnchor.constraint(equalTo: self.safeAreaLayoutGuide.topAnchor),
            cryptoCollectionView.leftAnchor.constraint(equalTo: self.safeAreaLayoutGuide.leftAnchor, constant: 10),
            cryptoCollectionView.rightAnchor.constraint(equalTo: self.safeAreaLayoutGuide.rightAnchor, constant: -10),
            cryptoCollectionView.bottomAnchor.constraint(equalTo: self.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}
