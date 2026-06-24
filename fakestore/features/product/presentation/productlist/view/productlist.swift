//
//  productlist.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import SwiftUI

struct ProductList: View {

    @StateObject private var viewModel: ProductListViewModel

    init() {

        let apiClient = APIClient()

        let repository =
        ProductRepository(apiClient: apiClient)

        let useCase =
        FetchProductUseCase(repository: repository)

        _viewModel = StateObject(
            wrappedValue: ProductListViewModel(
                fetchProductUseCase: useCase
            )
        )
    }

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView()

                } else if let error =
                            viewModel.errorMessage {

                    Text(error)

                } else {

                    List(viewModel.products) { product in

                        NavigationLink {

                            ProductDetailScreen(
                                product: product
                            )

                        } label: {

                            ProductRow(
                                product: product
                            )
                        }
                    }
                }
            }
            .navigationTitle("Products")
        }
        .task {
            await viewModel.loadProducts()
        }
    }
}
