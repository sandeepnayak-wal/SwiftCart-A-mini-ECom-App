//
//  ProductDetailViewController.swift
//  SwiftCart
//
//  Created by Sandeep on 20/08/25.
//

import UIKit

class ProductDetailViewController: UIViewController {
    private let product: ProductsModel

    private let swiftCartTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        return tableView
    }()
    
    init(product: ProductsModel) {
        self.product = product
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = product.name
        view.backgroundColor = .white
        navigationItem.backButtonTitle = ""
        
        view.addSubview(swiftCartTableView)
        NSLayoutConstraint.activate([
            swiftCartTableView.topAnchor.constraint(equalTo: view.topAnchor),
            swiftCartTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            swiftCartTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            swiftCartTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        swiftCartTableView.register(ProductDetailsCell.self, forCellReuseIdentifier: ProductDetailsCell.identifier)
        swiftCartTableView.dataSource = self
        swiftCartTableView.delegate = self
        swiftCartTableView.rowHeight = UITableView.automaticDimension
        
        //This is the observer to listen the cart updates.
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleCartUpdate(_:)),
            name: Notification.Name("cartUpdated"),
            object: nil
        )
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    //handle the cart updates.
    @objc private func handleCartUpdate(_ notification: Notification) {
        guard let updatedProduct = notification.userInfo?["product"] as? ProductsModel,
              let quantity = notification.userInfo?["quantity"] as? Int else { return }
        
        if updatedProduct.id == product.id {
            if let cell = swiftCartTableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? ProductDetailsCell {
                cell.updateQuantity(quantity) //This is to refresh the quantity
            }
        }
    }
}

// MARK: - TableView
extension ProductDetailViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ProductDetailsCell.identifier, for: indexPath) as! ProductDetailsCell
        
        let currentQuantity = CartManager.shared.allItems().first(where: { $0.product.id == product.id })?.quantity ?? 0
        
        cell.configure(with: product, quantity: currentQuantity)
        
        cell.onAddToCart = { [weak self] quantity in
            guard let self = self else { return }
            CartManager.shared.setItem(self.product, quantity: quantity)
            print("there are: \(quantity) \(self.product.name) in the cart")
        }
        return cell
    }
}
