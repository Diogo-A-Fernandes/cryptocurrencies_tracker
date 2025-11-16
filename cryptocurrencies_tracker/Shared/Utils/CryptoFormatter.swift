//
//  CryptoFormatter.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

import UIKit

struct CryptoFormatter {
    
    static func toDisplayModel(dto: DTOCryptoData) -> CryptoHomeScreenModel {
        
        let priceDouble = Double(dto.lastPrice) ?? 0.0
        let priceText = String(format: Constants.CryptoFormatter.priceFormat, priceDouble)
        
        let changeDouble = Double(dto.priceChange) ?? 0.0
        let changePercentDouble = Double(dto.priceChangePercent) ?? 0.0
        
        let changeIcon: UIImage
        let changeColor: UIColor
        
        if changeDouble >= 0 {
            changeIcon = UIImage(systemName: Constants.CryptoFormatter.ChangeIcon.up) ?? UIImage()
            changeColor = Constants.CryptoFormatter.ChangeColor.positive
        } else {
            changeIcon = UIImage(systemName: Constants.CryptoFormatter.ChangeIcon.down) ?? UIImage()
            changeColor = Constants.CryptoFormatter.ChangeColor.negative
        }
        
        let changeText = String(format: Constants.CryptoFormatter.changeFormat, changeDouble, changePercentDouble)
        
        let cryptoInfo = CryptoProvider.info(for: dto.symbol)
        let fullName = cryptoInfo?.fullName ?? dto.symbol
        let image = UIImage(named: cryptoInfo?.imageName ?? "") ?? UIImage()
        
        return CryptoHomeScreenModel(
            symbol: dto.symbol,
            fullName: fullName,
            image: image,
            priceText: priceText,
            changeIcon: changeIcon,
            changeColor: changeColor,
            changeText: changeText
        )
    }
    
    static func toDetailsModel(homeModel: CryptoHomeScreenModel, dto: DTOCryptoData) -> CryptoDetailsScreenModel {
        
        let priceDouble = Double(dto.lastPrice) ?? 0.0
        let priceText = String(format: Constants.CryptoFormatter.priceFormat, priceDouble)
        
        let changeDouble = Double(dto.priceChange) ?? 0.0
        let changePercentDouble = Double(dto.priceChangePercent) ?? 0.0
        
        let changeIcon: UIImage
        let changeColor: UIColor
        
        if changeDouble >= 0 {
            changeIcon = UIImage(systemName: Constants.CryptoFormatter.ChangeIcon.up) ?? UIImage()
            changeColor = Constants.CryptoFormatter.ChangeColor.positive
        } else {
            changeIcon = UIImage(systemName: Constants.CryptoFormatter.ChangeIcon.down) ?? UIImage()
            changeColor = Constants.CryptoFormatter.ChangeColor.negative
        }
        
        let changeText = String(format: Constants.CryptoFormatter.changeFormat, changeDouble, changePercentDouble)
        
        let highPrice = String(format: Constants.CryptoFormatter.priceFormat, Double(dto.highPrice) ?? 0.0)
        let lowPrice = String(format: Constants.CryptoFormatter.priceFormat, Double(dto.lowPrice) ?? 0.0)
        let openPrice = String(format: Constants.CryptoFormatter.priceFormat, Double(dto.openPrice) ?? 0.0)
        
        let volume = String(format: "%.2f", Double(dto.volume) ?? 0.0)
        let quoteVolume = String(format: "%.2f", Double(dto.quoteVolume) ?? 0.0)
        
        return CryptoDetailsScreenModel(
            fullName: homeModel.fullName,
            symbol: homeModel.symbol,
            highPrice: highPrice,
            lowPrice: lowPrice,
            image: homeModel.image,
            volume: volume,
            priceText: priceText,
            changeIcon: changeIcon,
            changeColor: changeColor,
            changeText: changeText,
            quoteVolume: quoteVolume,
            openPrice: openPrice
        )
    }
}
