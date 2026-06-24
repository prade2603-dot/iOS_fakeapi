//
//  productModel.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import Foundation

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
}
