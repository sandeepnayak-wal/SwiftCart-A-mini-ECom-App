//
//  ProductDetailsCell.swift
//  SwiftCart
//
//  Created by Sandeep on 20/08/25.
//

import UIKit
import Kingfisher

class ProductDetailsCell: UITableViewCell {
    
    static let identifier = "ProductDetailsCell"
    private var quantity = 0
    var onAddToCart: ((Int) -> Void)?
    
    private let productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textColor = .systemGreen
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let addToCartButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Add to Cart", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let minusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("−", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let quantityLabel: UILabel = {
        let label = UILabel()
        label.text = "0"
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let plusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        button.backgroundColor = .systemGray5
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var quantityStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [minusButton, quantityLabel, plusButton])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.isHidden = true
        return stack
    }()
    
    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        contentView.addSubview(productImageView)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(addToCartButton)
        contentView.addSubview(quantityStack)
        
        addToCartButton.addTarget(self, action: #selector(addToCartTapped), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(incrementQuantity), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(decrementQuantity), for: .touchUpInside)
        addToCartButton.addTarget(self, action: #selector(addTapped), for: .touchUpInside)
        
        setupConstraints()
        self.selectionStyle = .none
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            productImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            productImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 200),
            productImageView.heightAnchor.constraint(equalToConstant: 200),
            
            descriptionLabel.topAnchor.constraint(equalTo: productImageView.bottomAnchor, constant: 20),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            priceLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            priceLabel.leadingAnchor.constraint(equalTo: descriptionLabel.leadingAnchor),
            
            addToCartButton.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 20),
            addToCartButton.leadingAnchor.constraint(equalTo: descriptionLabel.leadingAnchor),
            addToCartButton.trailingAnchor.constraint(equalTo: descriptionLabel.trailingAnchor),
            addToCartButton.heightAnchor.constraint(equalToConstant: 50),
            addToCartButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            quantityStack.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 20),
            quantityStack.leadingAnchor.constraint(equalTo: descriptionLabel.leadingAnchor),
            quantityStack.trailingAnchor.constraint(equalTo: descriptionLabel.trailingAnchor),
            quantityStack.heightAnchor.constraint(equalToConstant: 50),
            quantityStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Actions
    @objc private func addToCartTapped() {
        quantity = 1
        quantityLabel.text = "\(quantity)"
        addToCartButton.isHidden = true
        quantityStack.isHidden = false
        onAddToCart?(quantity)
    }
    
    @objc private func incrementQuantity() {
        quantity += 1
        quantityLabel.text = "\(quantity)"
        onAddToCart?(quantity)
    }
    
    @objc private func decrementQuantity() {
        if quantity > 1 {
            quantity -= 1
            quantityLabel.text = "\(quantity)"
            onAddToCart?(quantity)
        } else {
            // back to Add to cart button
            quantity = 0
            quantityLabel.text = "0"
            addToCartButton.isHidden = false
            quantityStack.isHidden = true
            onAddToCart?(quantity)   // This is to notify the controller to remove if quantity is 0
        }
    }
    
    
    @objc private func addTapped() {
        onAddToCart?(quantity)
    }
    
    func configure(with product: ProductsModel, quantity: Int = 0) {
        descriptionLabel.text = product.description
        priceLabel.text = "$\(product.price)"
        if let url = URL(string: product.imageUrl) {
            productImageView.kf.setImage(with: url, options: [.transition(.fade(0.3))])
        }
        updateQuantity(quantity)
    }
    
    func updateQuantity(_ quantity: Int) {
        self.quantity = quantity
        quantityLabel.text = "\(quantity)"
        if quantity > 0 {
            addToCartButton.isHidden = true
            quantityStack.isHidden = false
        } else {
            addToCartButton.isHidden = false
            quantityStack.isHidden = true
        }
    }
}

