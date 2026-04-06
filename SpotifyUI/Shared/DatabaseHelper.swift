//
//  DatabaseHelper.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 3/29/26.
//

import Foundation

struct DatabaseHelper {
    
    func getProducts() async throws -> [Product] {
        // using dummy json.com
        guard let url = URL(string: "https://dummyjson.com/products") else {
            throw URLError(.badURL)
        }
        // data, URLResponse
        let(data, _) = try await URLSession.shared.data(from: url)
        let products = try JSONDecoder().decode(ProductArray.self, from: data)
        return products.products
    }
    
    func getUsers() async throws -> [User] {
        // using dummy json.com
        guard let url = URL(string: "https://dummyjson.com/users") else {
            throw URLError(.badURL)
        }
        // data, URLResponse
        let(data, _) = try await URLSession.shared.data(from: url)
        let users = try JSONDecoder().decode(UserArray.self, from: data)
        return users.users
    }
    
}
