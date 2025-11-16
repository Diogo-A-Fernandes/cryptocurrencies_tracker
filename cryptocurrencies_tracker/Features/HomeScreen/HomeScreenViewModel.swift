//
//  HomeScreenViewModel.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit
import Combine

final class HomeScreenViewModel {
    
    @Published var cryptos: [CryptoHomeScreenModel] = []
    
    private var dtoDict: [String: DTOCryptoData] = [:]
    private let webSocketService: BinanceWebSocketServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Init with Dependency Injection
    init(webSocketService: BinanceWebSocketServiceProtocol) {
        self.webSocketService = webSocketService
        bindWebSocket()
        self.webSocketService.connect()
    }
    
    // MARK: - Disconnect
    func disconnect() {
        webSocketService.disconnect()
    }
    
    // MARK: - Binding
    private func bindWebSocket() {
        webSocketService.cryptoPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] dto in
                self?.updateList(with: dto)
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Update List
    private func updateList(with dto: DTOCryptoData) {
        dtoDict[dto.symbol] = dto
        
        let model = CryptoFormatter.toDisplayModel(dto: dto)
        
        if let index = cryptos.firstIndex(where: { $0.symbol == dto.symbol }) {
            cryptos[index] = model
        } else {
            cryptos.append(model)
        }
    }
    
    // MARK: - Public helpers
    func dto(for symbol: String) -> DTOCryptoData? {
        return dtoDict[symbol]
    }
    
    func publisher(for symbol: String) -> AnyPublisher<DTOCryptoData, Never>? {
        guard dtoDict[symbol] != nil else { return nil }
        return webSocketService.cryptoPublisher
            .filter { $0.symbol == symbol }
            .eraseToAnyPublisher()
    }
}
