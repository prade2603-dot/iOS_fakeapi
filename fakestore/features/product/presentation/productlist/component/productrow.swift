//
//  Untitled.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//

import SwiftUI

struct ProductRow: View {

    let product: Product

    var body: some View {

        HStack(spacing: 12) {

            AsyncImage(
                url: URL(string: product.image)
            ) { image in

                image
                    .resizable()
                    .scaledToFit()

            } placeholder: {

                ProgressView()
            }
            .frame(width: 80, height: 80)

            VStack(alignment: .leading) {

                Text(product.title)
                    .font(.headline)
                    .lineLimit(2)

                Text("$\(product.price, specifier: "%.1f")")
                    .font(.subheadline)
                    .foregroundColor(.green)
            }
        }
    }
}
