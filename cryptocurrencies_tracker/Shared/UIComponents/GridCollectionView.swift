//
//  GridCollectionView.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit

class GridCollectionView : UICollectionView {
    
    // MARK: - Initialization
    
    init() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = CGSize(width: 180, height: 180)
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8
        
        super.init(frame: .zero, collectionViewLayout: layout)
        self.translatesAutoresizingMaskIntoConstraints = false
        self.backgroundColor = .clear
        
        self.register(CryptoViewCell.self, forCellWithReuseIdentifier: CryptoViewCell.reuseIdentifier)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
