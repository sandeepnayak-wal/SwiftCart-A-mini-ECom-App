//
//  SwiftCartHomeViewController.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import UIKit

class SwiftCartHomeViewController: UIViewController {
    
    var products : [ProductsModel] = []
    
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 180, height: 140)
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        return UICollectionView(frame: .zero, collectionViewLayout: layout)
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.backButtonTitle = ""
        
        collectionView.register(productsCollectionViewCell.self, forCellWithReuseIdentifier: productsCollectionViewCell.identifier)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        loadProducts()
    }
    
    
    private func loadProducts() {
        if let url = Bundle.main.url(forResource: "Product", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                products = try JSONDecoder().decode([ProductsModel].self, from: data)
                collectionView.reloadData()
            } catch {
                print("Sandeep Error: \(error)")
            }
        }
    }
}

extension SwiftCartHomeViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: productsCollectionViewCell.identifier, for: indexPath) as! productsCollectionViewCell
        cell.configure(with: products[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let products = self.products[indexPath.item]
        let productDetailsVC = ProductDetailViewController(product: products)
        navigationController?.pushViewController(productDetailsVC, animated: true)
    }
}
