//
//  HomeScreenViewControllerLogicTests.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/16/25.
//

import XCTest
import UIKit
@testable import CryptocurrenciesTracker

final class HomeScreenViewControllerLogicTests: XCTestCase {
    
    var viewModel: HomeScreenViewModel!
    var sut: HomeScreenViewController!
    
    override func setUp() {
        super.setUp()
        viewModel = HomeScreenViewModel(webSocketService: MockWebSocketService())
        sut = HomeScreenViewController(viewModel: viewModel)
        _ = sut.view
    }
    
    override func tearDown() {
        sut = nil
        viewModel = nil
        super.tearDown()
    }
    
    func testOnSelectCryptoCalledWithCorrectItem() {
        let crypto = CryptoHomeScreenModel(
            symbol: "BTCUSDT",
            fullName: "Bitcoin",
            image: UIImage(systemName: "bitcoinsign.circle.fill") ?? UIImage(),
            priceText: "10000.0 $",
            changeIcon: UIImage(systemName: "arrow.up.right") ?? UIImage(),
            changeColor: .green,
            changeText: "+5.0%"
        )
        viewModel.cryptos = [crypto]
        
        var selectedCrypto: CryptoHomeScreenModel? = nil
        sut.onSelectCrypto = { model in
            selectedCrypto = model
        }
        
        sut.collectionView(sut.homeView.cryptoCollectionView, didSelectItemAt: IndexPath(item: 0, section: 0))
        
        XCTAssertEqual(selectedCrypto?.symbol, "BTCUSDT")
        XCTAssertEqual(selectedCrypto?.priceText, "10000.0 $")
    }
    
    func testTitleIsSetCorrectly() {
        XCTAssertEqual(sut.title, "Crypto Tracker")
    }
    
    func testViewModelIsInjected() {
        XCTAssertNotNil(sut.viewModel)
    }
}
