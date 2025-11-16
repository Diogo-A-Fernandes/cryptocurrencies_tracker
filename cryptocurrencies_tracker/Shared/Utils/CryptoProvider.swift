//
//  CryptoProvider.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

struct CryptoInfo {
    let imageName: String
    let fullName: String
}

struct CryptoProvider {
    
    static let cryptos: [String: CryptoInfo] = [
        "BTCUSDT": CryptoInfo(imageName: "bitcoin-btc-logo", fullName: "Bitcoin"),
        "ETHUSDT": CryptoInfo(imageName: "ethereum-eth-logo", fullName: "Ethereum"),
        "ADAUSDT": CryptoInfo(imageName: "cardano-ada-logo", fullName: "Cardano"),
        "XRPUSDT": CryptoInfo(imageName: "xrp-xrp-logo", fullName: "XRP"),
        "SOLUSDT": CryptoInfo(imageName: "solana-sol-logo", fullName: "Solana")
    ]
    
    static func info(for symbol: String) -> CryptoInfo? {
        return cryptos[symbol]
    }
}
