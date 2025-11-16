//
//  UntMockWebSocketServiceitled.swift
//  CryptocurrenciesTracker
//
//  Created by user287456 on 11/16/25.
//

import Combine
@testable import CryptocurrenciesTracker

final class MockWebSocketService: BinanceWebSocketServiceProtocol {
    let cryptoSubject = PassthroughSubject<DTOCryptoData, Never>()
    
    var cryptoPublisher: AnyPublisher<DTOCryptoData, Never> {
        cryptoSubject.eraseToAnyPublisher()
    }
    
    var connectCalled = false
    var disconnectCalled = false
    
    func connect() {
        connectCalled = true
    }
    
    func disconnect() {
        disconnectCalled = true
    }
}
