//
//  productlistviewmodel.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import Foundation
internal import Combine

@MainActor
final class ProductListViewModel: ObservableObject {

    @Published var products: [Product] = []

    @Published var isLoading = false

    @Published var errorMessage: String?

    private let fetchProductUseCase: FetchProductUseCase

    init(fetchProductUseCase: FetchProductUseCase) {
        self.fetchProductUseCase = fetchProductUseCase
    }

    func loadProducts() async {

        isLoading = true
        errorMessage = nil

        do {
            products =
            try await fetchProductUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
