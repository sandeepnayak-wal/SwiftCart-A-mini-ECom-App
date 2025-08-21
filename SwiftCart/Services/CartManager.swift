//
//  CartManager.swift
//  SwiftCart
//
//  Created by Sandeep on 20/08/25.
//

import Foundation

struct CartItem {
    let product: ProductsModel
    var quantity: Int
}

final class CartManager {
    static let shared = CartManager()
    
    private init() {}
    
    private(set) var items: [CartItem] = []
        
    private func notifyUpdate(for product: ProductsModel, quantity: Int) {
        NotificationCenter.default.post(
            name: Notification.Name("cartUpdated"),
            object: nil,
            userInfo: ["product": product, "quantity": quantity]
        )
    }
    
    func setItem(_ product: ProductsModel, quantity: Int) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity = quantity
            if quantity == 0 {
                items.remove(at: index)
            }
        } else if quantity > 0 {
            let newItem = CartItem(product: product, quantity: quantity)
            items.append(newItem)
        }
        notifyUpdate(for: product, quantity: quantity)
    }

    // This is to increment the product quantity
    func addItem(_ product: ProductsModel, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity += quantity
            notifyUpdate(for: product, quantity: items[index].quantity)
        } else {
            let newItem = CartItem(product: product, quantity: quantity)
            items.append(newItem)
            notifyUpdate(for: product, quantity: quantity)
        }
    }

    // Update quantity -Cart screen +/−
    func updateQuantity(for product: ProductsModel, quantity: Int) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity = quantity
            if quantity == 0 {
                items.remove(at: index)
            }
        } else if quantity > 0 {
            let newItem = CartItem(product: product, quantity: quantity)
            items.append(newItem)
        }
        notifyUpdate(for: product, quantity: quantity)
    }
    
    func allItems() -> [CartItem] {
        return items
    }
    
    // remove product completely
    func removeItem(_ product: ProductsModel) {
        items.removeAll { $0.product.id == product.id }
        notifyUpdate(for: product, quantity: 0)
    }
    
    // clear cart
    func clearCart() {
        let products = items.map { $0.product }
        items.removeAll()
        for product in products {
            notifyUpdate(for: product, quantity: 0)
        }
    }
    
    // Get total price
    func totalPrice() -> Double {
        return items.reduce(0) { $0 + ($1.product.price * Double($1.quantity)) }
    }
    
    // Get total count
    func totalItems() -> Int {
        return items.reduce(0) { $0 + $1.quantity }
    }
}



