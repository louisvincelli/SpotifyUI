//
//  ContentView.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 3/29/26.
//

// reusable cells in components. nonreusable screens in core.

import SwiftUI
import SwiftfulUI
import SwiftfulRouting

struct ContentView: View {
    
    //@State private var users: [User] = []
    //@State private var products: [Product] = []
    
    @Environment(\.router) var router
    
    var body: some View {
        List {
            Button("Open Spotify") {
                router.showScreen(.fullScreenCover) { _ in
                    SpotifyHomeView()
                }
            }
        }
//        ScrollView {
//            VStack {
//                ForEach(products) { product in
//                    Text(product.title)
//                }
//            }
//        }
        //.padding()
        // task triggers as soon as screen appears
//        .task {
//            await getData()
//        }
    }
    
//    private func getData() async {
//        do {
//            users = try await DatabaseHelper().getUsers()
//            products = try await DatabaseHelper().getProducts()
//        } catch {
//            
//        }
//    }
}

#Preview {
    RouterView { _ in
        ContentView()
    }
}
