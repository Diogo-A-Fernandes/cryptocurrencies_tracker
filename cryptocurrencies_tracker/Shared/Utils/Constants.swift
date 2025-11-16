//
//  Constants.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/15/25.
//

import UIKit

struct Constants {
    
    struct WebSocket {
        static let url = "wss://stream.binance.com:9443/stream?streams=btcusdt@ticker/ethusdt@ticker/adausdt@ticker/xrpusdt@ticker/solusdt@ticker"
        static let pingInterval: TimeInterval = 30
        static let maxRetryAttempts = 5
    }
    
    struct Logging {
        static let connecting = "Connecting WebSocket..."
        static let pingError = "Ping error:"
        static let receiveError = "Receive error:"
        static let decodeError = "Decode error:"
        static let handlingDisconnect = "Handling disconnect..."
        static let maxRetryReached = "Max retry attempts reached. Giving up."
        static let reconnecting = "Reconnecting in %0.1f seconds... Attempt %d"
        static let webSocketOpened = "WebSocket opened!"
        static let webSocketClosed = "WebSocket closed — reconnecting…"
    }
    
    struct CryptoFormatter {
        static let priceFormat = "%.2f $"
        static let changeFormat = "%+.2f $ (%+.2f%%)"
        
        struct ChangeIcon {
            static let up = "arrowtriangle.up.fill"
            static let down = "arrowtriangle.down.fill"
        }
        
        struct ChangeColor {
            static let positive = UIColor.green
            static let negative = UIColor.red
        }
    }
}
