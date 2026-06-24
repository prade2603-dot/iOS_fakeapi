//
//  fetchproductusecase.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import Foundation

final class FetchProductUseCase {

    private let repository: ProductRepositoryProtocol

    init(repository: ProductRepositoryProtocol) {
        self.repository = repository
    }

    func execute() async throws -> [Product] {
        try await repository.fetchProducts()
    }
}
