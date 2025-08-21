//
//  ProductsModel.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import Foundation

struct ProductsModel: Codable {
    let id: Int
    let name: String
    let price: Double
    let imageUrl: String
    let description: String
}
