//
//  HomeScreenViewModelTests.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/16/25.
//

import XCTest
import Combine
@testable import CryptocurrenciesTracker

final class HomeScreenViewModelTests: XCTestCase {

    var viewModel: HomeScreenViewModel!
    var mockService: MockWebSocketService!
    var cancellables: Set<AnyCancellable>!

    override func setUp() {
        super.setUp()
        mockService = MockWebSocketService()
        viewModel = HomeScreenViewModel(webSocketService: mockService)
        cancellables = []
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        cancellables = nil
        super.tearDown()
    }

    func testInitCallsConnect() {
        XCTAssertTrue(mockService.connectCalled)
    }

    func testUpdateListAddsNewCrypto() {
        let dto = DTOCryptoData(
            symbol: "BTCUSDT",
            priceChange: "100",
            priceChangePercent: "1.0",
            lastPrice: "50000",
            highPrice: "51000",
            lowPrice: "49000",
            volume: "1000",
            quoteVolume: "50000000",
            openPrice: "49500"
        )

        let expectation = XCTestExpectation(description: "cryptos array updated")

        viewModel.$cryptos
            .dropFirst() // Ignore initial value
            .sink { cryptos in
                XCTAssertEqual(cryptos.count, 1)
                XCTAssertEqual(cryptos.first?.symbol, "BTCUSDT")
                expectation.fulfill()
            }
            .store(in: &cancellables)

        mockService.cryptoSubject.send(dto)

        wait(for: [expectation], timeout: 1)
    }

    func testUpdateListUpdatesExistingCrypto() {
        let dto1 = DTOCryptoData(
            symbol: "BTCUSDT",
            priceChange: "100",
            priceChangePercent: "1.0",
            lastPrice: "50000",
            highPrice: "51000",
            lowPrice: "49000",
            volume: "1000",
            quoteVolume: "50000000",
            openPrice: "49500"
        )
        let dto2 = DTOCryptoData(
            symbol: "BTCUSDT",
            priceChange: "150",
            priceChangePercent: "1.5",
            lastPrice: "60000",
            highPrice: "61000",
            lowPrice: "59000",
            volume: "1200",
            quoteVolume: "60000000",
            openPrice: "59500"
        )

        let expectation = XCTestExpectation(description: "cryptos array updated with new price")
        expectation.expectedFulfillmentCount = 2

        viewModel.$cryptos
            .dropFirst()
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        mockService.cryptoSubject.send(dto1)
        mockService.cryptoSubject.send(dto2)

        wait(for: [expectation], timeout: 2)

        XCTAssertEqual(viewModel.cryptos.count, 1)
        XCTAssertEqual(viewModel.cryptos.first?.symbol, "BTCUSDT")

        // Ajuste aqui para o formato esperado do preço formatado
        XCTAssertEqual(viewModel.cryptos.first?.priceText, "60000.00 $")
    }

    func testDtoForSymbolReturnsCorrectDTO() {
        let dto = DTOCryptoData(
            symbol: "ETHUSDT",
            priceChange: "50",
            priceChangePercent: "1.7",
            lastPrice: "3000",
            highPrice: "3100",
            lowPrice: "2900",
            volume: "2000",
            quoteVolume: "6000000",
            openPrice: "2950"
        )
        mockService.cryptoSubject.send(dto)

        let expectation = XCTestExpectation(description: "dto updated")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            let retrievedDTO = self.viewModel.dto(for: "ETHUSDT")
            XCTAssertNotNil(retrievedDTO)
            XCTAssertEqual(retrievedDTO?.symbol, "ETHUSDT")
            expectation.fulfill()
        }
        wait(for: [expectation], timeout: 1)
    }

    func testPublisherForSymbolFiltersCorrectly() {
        let dto1 = DTOCryptoData(
            symbol: "BTCUSDT",
            priceChange: "100",
            priceChangePercent: "1.0",
            lastPrice: "50000",
            highPrice: "51000",
            lowPrice: "49000",
            volume: "1000",
            quoteVolume: "50000000",
            openPrice: "49500"
        )
        let dto2 = DTOCryptoData(
            symbol: "ETHUSDT",
            priceChange: "50",
            priceChangePercent: "1.7",
            lastPrice: "3000",
            highPrice: "3100",
            lowPrice: "2900",
            volume: "2000",
            quoteVolume: "6000000",
            openPrice: "2950"
        )

        var received: [DTOCryptoData] = []
        let expectation = XCTestExpectation(description: "Publisher emits filtered DTOs")

        mockService.cryptoSubject.send(dto1)
        mockService.cryptoSubject.send(dto2)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            guard let publisher = self.viewModel.publisher(for: "ETHUSDT") else {
                XCTFail("Expected publisher for ETHUSDT")
                return
            }

            publisher
                .sink { dto in
                    received.append(dto)
                    if received.count == 1 {
                        expectation.fulfill()
                    }
                }
                .store(in: &self.cancellables)

            // Envie novamente para disparar o publisher
            self.mockService.cryptoSubject.send(dto1)
            self.mockService.cryptoSubject.send(dto2)
        }

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(received.count, 1)
        XCTAssertEqual(received.first?.symbol, "ETHUSDT")
    }


    func testDisconnectCallsServiceDisconnect() {
        viewModel.disconnect()
        XCTAssertTrue(mockService.disconnectCalled)
    }
}
