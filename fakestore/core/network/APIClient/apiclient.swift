//
//  apiclient.swift
//  fakestore
//
//  Created by Dilipan Kandasamy on 24/06/26.
//



import Foundation

protocol APIClientProtocol {
    func getProducts() async throws -> [Product]
}

final class APIClient: APIClientProtocol {

    func getProducts() async throws -> [Product] {

        guard let url = URL(
            string: "https://fakestoreapi.com/products"
        ) else {
            throw URLError(.badURL)
        }

        let (data, response) =
        try await URLSession.shared.data(from: url)

        guard let response =
                response as? HTTPURLResponse,
              response.statusCode == 200
        else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(
            [Product].self,
            from: data
        )
    }
}
