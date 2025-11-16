//
//  DefaultBinanceWebSocketService.swift
//  CryptocurrenciesTracker
//
//  Created by Diogo on 11/13/25.
//

import UIKit
import Combine

final class DefaultBinanceWebSocketService: NSObject, URLSessionWebSocketDelegate, BinanceWebSocketServiceProtocol {
    
    private var webSocket: URLSessionWebSocketTask?
    private var pingTimer: Timer?
    private var session: URLSession
    
    private var isConnected = false
    private var isConnecting = false
    
    private var retryAttempt = 0
    
    // MARK: - Publisher
    private let subject = PassthroughSubject<DTOCryptoData, Never>()
    var cryptoPublisher: AnyPublisher<DTOCryptoData, Never> {
        subject.eraseToAnyPublisher()
    }
    
    // MARK: - Init with injectable URLSession
    
    init(session: URLSession? = nil) {
        if let session = session {
            self.session = session
        } else {
            self.session = URLSession(configuration: .default, delegate: nil, delegateQueue: .main)
        }
        super.init()
        if self.session.delegate == nil {
            self.session = URLSession(configuration: .default, delegate: self, delegateQueue: .main)
        }
    }
    
    // MARK: - Connect
    func connect() {
        guard !isConnected && !isConnecting else { return }
        isConnecting = true
        print(Constants.Logging.connecting)
        
        guard let url = URL(string: Constants.WebSocket.url) else {
            isConnecting = false
            return
        }
        webSocket = session.webSocketTask(with: url)
        webSocket?.resume()
    }
    
    // MARK: - Ping
    func ping() {
        webSocket?.sendPing { [weak self] error in
            if let error = error {
                print("\(Constants.Logging.pingError) \(error.localizedDescription)")
                self?.handleDisconnect()
            }
        }
    }
    
    func startPinging() {
        pingTimer = Timer.scheduledTimer(withTimeInterval: Constants.WebSocket.pingInterval,
                                         repeats: true) { [weak self] _ in
            self?.ping()
        }
    }
    
    func stopPinging() {
        pingTimer?.invalidate()
        pingTimer = nil
    }
    
    // MARK: - Receiving
    func receive() {
        webSocket?.receive { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let message):
                switch message {
                case .data:
                    break
                case .string(let text):
                    self.parseMessage(text)
                @unknown default:
                    break
                }
                self.receive()
                
            case .failure(let error):
                print("\(Constants.Logging.receiveError) \(error.localizedDescription)")
                self.handleDisconnect()
            }
        }
    }
    
    // MARK: - Parsing
    private func parseMessage(_ text: String) {
        guard let data = text.data(using: .utf8) else { return }
        
        do {
            let decoded = try JSONDecoder().decode(DTOCryptoTickerModel.self, from: data)
            subject.send(decoded.data)
        } catch {
            print("\(Constants.Logging.decodeError) \(error)")
        }
    }
    
    // MARK: - Handle disconnect and reconnect
    private func handleDisconnect() {
        guard isConnected || isConnecting else { return }
        
        print(Constants.Logging.handlingDisconnect)
        isConnected = false
        isConnecting = false
        
        stopPinging()
        webSocket?.cancel(with: .goingAway, reason: nil)
        session.invalidateAndCancel()
        
        attemptReconnect()
    }
    
    private func attemptReconnect() {
        guard retryAttempt < Constants.WebSocket.maxRetryAttempts else {
            print(Constants.Logging.maxRetryReached)
            return
        }
        
        let delay = pow(2.0, Double(retryAttempt))
        print(String(format: Constants.Logging.reconnecting, delay, retryAttempt + 1))
        
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            self?.retryAttempt += 1
            self?.connect()
        }
    }
    
    // MARK: - Disconnect
    func disconnect() {
        isConnected = false
        isConnecting = false
        retryAttempt = 0
        stopPinging()
        webSocket?.cancel(with: .goingAway, reason: nil)
        session.invalidateAndCancel()
    }
    
    // MARK: - URLSessionWebSocketDelegate
    
    func urlSession(_ session: URLSession,
                    webSocketTask: URLSessionWebSocketTask,
                    didOpenWithProtocol protocol: String?) {
        print(Constants.Logging.webSocketOpened)
        isConnected = true
        isConnecting = false
        retryAttempt = 0
        startPinging()
        receive()
    }
    
    func urlSession(_ session: URLSession,
                    webSocketTask: URLSessionWebSocketTask,
                    didCloseWith closeCode: URLSessionWebSocketTask.CloseCode,
                    reason: Data?) {
        print(Constants.Logging.webSocketClosed)
        handleDisconnect()
    }
}
