//
//  CartCell.swift
//  SwiftCart
//
//  Created by Sandeep on 20/08/25.
//

import UIKit

class CartCell: UITableViewCell {
    static let identifier = "CartCell"
    
    var onQuantityChange: ((Int) -> Void)?
    
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.widthAnchor.constraint(equalToConstant: 80).isActive = true
        imageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 16)
        label.numberOfLines = 1
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .darkGray
        label.numberOfLines = 1
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGreen
        return label
    }()
    
    private let quantityLabel: UILabel = {
        let label = UILabel()
        label.text = "1"
        label.textAlignment = .center
        label.widthAnchor.constraint(equalToConstant: 40).isActive = true
        return label
    }()
    
    private let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("−", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        return button
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        return button
    }()
    
    private var currentQuantity = 1
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        let quantityStack = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        quantityStack.axis = .horizontal
        quantityStack.spacing = 8
        quantityStack.alignment = .center
        
        let infoStack = UIStackView(arrangedSubviews: [nameLabel, descriptionLabel, priceLabel, quantityStack])
        infoStack.axis = .vertical
        infoStack.spacing = 4
        
        let mainStack = UIStackView(arrangedSubviews: [productImageView, infoStack])
        mainStack.axis = .horizontal
        mainStack.spacing = 12
        mainStack.alignment = .center
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(mainStack)
        
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
        
        minusButton.addTarget(self, action: #selector(didTapMinus), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(didTapPlus), for: .touchUpInside)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with product: ProductsModel, quantity: Int) {
        nameLabel.text = product.name
        descriptionLabel.text = product.description
        priceLabel.text = "$\(product.price)"
        if let url = URL(string: product.imageUrl) {
            productImageView.kf.setImage(
                with: url,
                options: [.transition(.fade(0.3))]
            )
        }
        
        currentQuantity = quantity
        quantityLabel.text = "\(quantity)"
    }
    
    @objc private func didTapMinus() {
        if currentQuantity > 1 {
            currentQuantity -= 1
            quantityLabel.text = "\(currentQuantity)"
            onQuantityChange?(currentQuantity)
        } else {
            // remove the item from cart if 0
            currentQuantity = 0
            onQuantityChange?(0)
        }
    }
    
    @objc private func didTapPlus() {
        currentQuantity += 1
        quantityLabel.text = "\(currentQuantity)"
        onQuantityChange?(currentQuantity)
    }
}

