//
//  User.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 3/29/26.
//

import Foundation

// data model for user
struct UserArray: Codable {
    let users: [User]
    let total, skip, limit: Int
}

struct User: Codable, Identifiable {
    let id: Int
    let firstName, lastName: String
    let age: Int
    let email, phone, username, password: String
    let image: String
    let height: Int
    let weight: Double
    
    static var mock: User {
        User(
            id: 444,
            firstName: "Louis",
            lastName: "Vincelli",
            age: 99,
            email: "hi@hi.com",
            phone: "",
            username: "me",
            password: "",
            image: Constants.randomImage,
            height: 180,
            weight: 200
        )
    }
}
