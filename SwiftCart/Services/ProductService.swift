//
//  ProductService.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import Foundation

class ProductService {
    
    static func loadProducts() -> [ProductsModel] {
        guard let url = Bundle.main.url(forResource: "Product", withExtension: "json") else {
            print(" products.json not found")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let products = try JSONDecoder().decode([ProductsModel].self, from: data)
            return products
        } catch {
            print("Error decoding products: \(error)")
            return []
        }
    }
}

