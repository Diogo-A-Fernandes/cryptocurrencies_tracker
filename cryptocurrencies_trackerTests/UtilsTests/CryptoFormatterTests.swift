//
//  CryptoFormatterTests.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/16/25.
//

import XCTest
@testable import CryptocurrenciesTracker
import UIKit

final class CryptoFormatterTests: XCTestCase {

    // MARK: - Helpers

    func makeDTO(
        symbol: String = "BTCUSDT",
        lastPrice: String = "12345.6789",
        priceChange: String = "10.55",
        priceChangePercent: String = "2.45",
        highPrice: String = "13000",
        lowPrice: String = "12000",
        openPrice: String = "12500",
        volume: String = "987.654",
        quoteVolume: String = "54321.123"
    ) -> DTOCryptoData {
        return DTOCryptoData(
            symbol: symbol,
            priceChange: priceChange,
            priceChangePercent: priceChangePercent,
            lastPrice: lastPrice,
            highPrice: highPrice,
            lowPrice: lowPrice,
            volume: volume,
            quoteVolume: quoteVolume,
            openPrice: openPrice
        )
    }

    // MARK: - Tests: toDisplayModel

    func test_toDisplayModel_formatsPriceCorrectly() {
        let dto = makeDTO(lastPrice: "123.4567")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        XCTAssertEqual(model.priceText, "123.46 $")
    }

    func test_toDisplayModel_positiveChange_usesUpArrowAndGreenColor() {
        let dto = makeDTO(priceChange: "5")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        let expectedIcon = UIImage(systemName: "arrowtriangle.up.fill")
        XCTAssertEqual(model.changeIcon.pngData(), expectedIcon?.pngData())
        XCTAssertEqual(model.changeColor, .green)
    }

    func test_toDisplayModel_negativeChange_usesDownArrowAndRedColor() {
        let dto = makeDTO(priceChange: "-1")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        let expectedIcon = UIImage(systemName: "arrowtriangle.down.fill")
        XCTAssertEqual(model.changeIcon.pngData(), expectedIcon?.pngData())
        XCTAssertEqual(model.changeColor, .red)
    }

    func test_toDisplayModel_formatsChangeTextCorrectly() {
        let dto = makeDTO(priceChange: "-3.5", priceChangePercent: "-1.75")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        XCTAssertEqual(model.changeText, "-3.50 $ (-1.75%)")
    }

    func test_toDisplayModel_usesCryptoProviderInfo() {
        // PRECISAS de garantir que o CryptoProvider tem esta entry no projeto,
        // ou adaptas o nome aqui para corresponder aos teus dados.
        let dto = makeDTO(symbol: "BTCUSDT")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        XCTAssertEqual(model.fullName, "Bitcoin")   // definido no teu CryptoProvider
    }

    func test_toDisplayModel_fallback_WhenCryptoNotFound() {
        let dto = makeDTO(symbol: "UNKNOWN")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        XCTAssertEqual(model.fullName, "UNKNOWN")
    }

    func test_toDisplayModel_invalidNumbersFallbackToZero() {
        let dto = makeDTO(lastPrice: "abc", priceChange: "xyz", priceChangePercent: "qqq")
        let model = CryptoFormatter.toDisplayModel(dto: dto)

        XCTAssertEqual(model.priceText, "0.00 $")
        XCTAssertEqual(model.changeText, "+0.00 $ (+0.00%)")
    }

    // MARK: - Tests: toDetailsModel

    func test_toDetailsModel_formatsAllFieldsCorrectly() {
        let dto = makeDTO(
            lastPrice: "15000",
            highPrice: "16000",
            lowPrice: "14000",
            openPrice: "14500",
            volume: "100.5",
            quoteVolume: "250.75"
        )

        let homeModel = CryptoFormatter.toDisplayModel(dto: dto)
        let details = CryptoFormatter.toDetailsModel(homeModel: homeModel, dto: dto)

        XCTAssertEqual(details.priceText, "15000.00 $")
        XCTAssertEqual(details.highPrice, "16000.00 $")
        XCTAssertEqual(details.lowPrice, "14000.00 $")
        XCTAssertEqual(details.openPrice, "14500.00 $")
        XCTAssertEqual(details.volume, "100.50")
        XCTAssertEqual(details.quoteVolume, "250.75")
    }

    func test_toDetailsModel_negativeChange_setsDownArrowAndRed() {
        let dto = makeDTO(priceChange: "-7")
        let home = CryptoFormatter.toDisplayModel(dto: dto)
        let details = CryptoFormatter.toDetailsModel(homeModel: home, dto: dto)

        let expectedIcon = UIImage(systemName: "arrowtriangle.down.fill")
        XCTAssertEqual(details.changeIcon.pngData(), expectedIcon?.pngData())
        XCTAssertEqual(details.changeColor, .red)
    }
}
