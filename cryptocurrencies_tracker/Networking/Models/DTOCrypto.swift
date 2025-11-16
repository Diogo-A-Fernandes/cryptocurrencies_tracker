//
//  DTOCrypto.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/13/25.
//

struct DTOCryptoTickerModel: Codable {
    let stream: String
    let data: DTOCryptoData
}

struct DTOCryptoData: Codable {
    let symbol: String
    let priceChange: String
    let priceChangePercent: String
    let lastPrice: String
    let highPrice: String
    let lowPrice: String
    let volume: String
    let quoteVolume: String
    let openPrice: String
    
    enum CodingKeys: String, CodingKey {
        case symbol = "s"
        case priceChange = "p"
        case priceChangePercent = "P"
        case lastPrice = "c"
        case highPrice = "h"
        case lowPrice = "l"
        case volume = "v"
        case quoteVolume = "q"
        case openPrice = "o"
    }
}
