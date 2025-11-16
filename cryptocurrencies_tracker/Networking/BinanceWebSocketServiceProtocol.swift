//
//  BinanceWebSocketServiceProtocol.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

import Combine

protocol BinanceWebSocketServiceProtocol: AnyObject {
    var cryptoPublisher: AnyPublisher<DTOCryptoData, Never> { get }
    func connect()
    func disconnect()
}
