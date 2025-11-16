//
//  DetailsScreenViewModel.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

import UIKit
import Combine

class DetailsScreenViewModel {
    
    // MARK: - Published Properties
    
    @Published var cryptoDetails: CryptoDetailsScreenModel
    
    // MARK: - Private Properties
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    
    init(homeModel: CryptoHomeScreenModel, dto: DTOCryptoData, homeViewModel: HomeScreenViewModel) {
        
        self.cryptoDetails = CryptoFormatter.toDetailsModel(homeModel: homeModel, dto: dto)
        
        homeViewModel.publisher(for: homeModel.symbol)?
            .receive(on: DispatchQueue.main)
            .sink { [weak self] updatedDTO in
                guard let self = self else { return }
                self.cryptoDetails = CryptoFormatter.toDetailsModel(homeModel: homeModel, dto: updatedDTO)
            }
            .store(in: &cancellables)
    }
}
