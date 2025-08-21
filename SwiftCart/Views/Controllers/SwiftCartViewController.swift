//
//  SwiftCartViewController.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import UIKit

class SwiftCartViewController: UIViewController {
    
    private let tableView: UITableView = {
        let table = UITableView()
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()
    
    private var cartItems: [CartItem] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Cart"
        view.backgroundColor = .white
        
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.register(CartCell.self, forCellReuseIdentifier: CartCell.identifier)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        cartItems = CartManager.shared.allItems()
        tableView.reloadData()
    }
}

extension SwiftCartViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cartItems.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CartCell.identifier, for: indexPath) as! CartCell
        let item = cartItems[indexPath.row]
        cell.configure(with: item.product, quantity: item.quantity)
        
        // handle quantity updates
        cell.onQuantityChange = { [weak self] newQuantity in
            CartManager.shared.updateQuantity(for: item.product, quantity: newQuantity)
            self?.cartItems = CartManager.shared.allItems()
            self?.tableView.reloadData()
        }
        
        return cell
    }
}

