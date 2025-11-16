//
//  DetailsScreenView.swift
//  CryptocurrenciesTracker
//

import UIKit

class DetailsScreenView: UIView {
    
    // MARK: - UI Components
    
    private let cryptoImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.widthAnchor.constraint(equalToConstant: 80).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 80).isActive = true
        return iv
    }()
    
    private let symbolLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18)
        label.textColor = .darkGray
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 24)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let changeIconView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.widthAnchor.constraint(equalToConstant: 16).isActive = true
        iv.heightAnchor.constraint(equalToConstant: 16).isActive = true
        return iv
    }()
    
    private let changeLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let highPriceLabel = UILabel()
    private let lowPriceLabel = UILabel()
    private let openPriceLabel = UILabel()
    private let volumeLabel = UILabel()
    private let quoteVolumeLabel = UILabel()
    
    // MARK: - Stacks
    
    private lazy var changeStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [changeIconView, changeLabel])
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var priceStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [priceLabel, changeStack])
        stack.axis = .horizontal
        stack.distribution = .fillProportionally
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var statsStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            highPriceLabel,
            lowPriceLabel,
            openPriceLabel,
            volumeLabel,
            quoteVolumeLabel
        ])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private lazy var mainStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [
            cryptoImageView,
            symbolLabel,
            priceStack,
            statsStack
        ])
        stack.axis = .vertical
        stack.spacing = 12
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // MARK: - Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        setupLayout()
        setupStatsLabels()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Layout
    
    private func setupLayout() {
        addSubview(mainStack)
        
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            mainStack.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -16),
            mainStack.centerXAnchor.constraint(equalTo: centerXAnchor),
            mainStack.bottomAnchor.constraint(lessThanOrEqualTo: safeAreaLayoutGuide.bottomAnchor, constant: -20),
        ])
    }
    
    private func setupStatsLabels() {
        [highPriceLabel, lowPriceLabel, openPriceLabel, volumeLabel, quoteVolumeLabel].forEach { label in
            label.font = UIFont.systemFont(ofSize: 16)
            label.textColor = .darkGray
            label.textAlignment = .center
            label.translatesAutoresizingMaskIntoConstraints = false
        }
    }
    
    // MARK: - Configure
    
    func configure(with crypto: CryptoDetailsScreenModel) {
        cryptoImageView.image = crypto.image
        symbolLabel.text = crypto.symbol
        priceLabel.text = crypto.priceText
        changeIconView.image = crypto.changeIcon
        changeIconView.tintColor = crypto.changeColor
        changeLabel.text = crypto.changeText
        
        highPriceLabel.text = "High: \(crypto.highPrice)"
        lowPriceLabel.text = "Low: \(crypto.lowPrice)"
        openPriceLabel.text = "Open: \(crypto.openPrice)"
        volumeLabel.text = "Volume: \(crypto.volume)"
        quoteVolumeLabel.text = "Quote Volume: \(crypto.quoteVolume)"
    }
}
