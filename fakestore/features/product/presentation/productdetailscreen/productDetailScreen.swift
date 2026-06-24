//
//  productDetailScreen.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import SwiftUI

struct ProductDetailScreen: View {

    let product: Product

    var body: some View {

        ScrollView {

            AsyncImage(
                url: URL(string: product.image)
            ) { image in

                image
                    .resizable()
                    .scaledToFit()

            } placeholder: {

                ProgressView()
            }
            .frame(height: 250)

            VStack(alignment: .leading,
                   spacing: 12) {

                Text(product.title)
                    .font(.title2)

                Text(product.category)
                    .foregroundColor(.gray)

                Text(
                    "$\(product.price, specifier: "%.2f")"
                )
                .font(.title3)
                .foregroundColor(.green)

                Text(product.description)
            }
            .padding()
        }
        .navigationTitle("Details")
    }
}
