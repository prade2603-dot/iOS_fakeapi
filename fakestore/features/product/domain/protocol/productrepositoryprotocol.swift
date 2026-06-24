//
//  productrepositoryprotocol.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import Foundation

protocol ProductRepositoryProtocol {
    func fetchProducts() async throws -> [Product]
}
