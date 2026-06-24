//
//  productrespository.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import Foundation

final class ProductRepository: ProductRepositoryProtocol {

    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }

    func fetchProducts() async throws -> [Product] {
        try await apiClient.getProducts()
    }
}
