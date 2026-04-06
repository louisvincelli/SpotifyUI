//
//  SpotifyHomeView.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 4/3/26.
//

// if mulitple states like selected diff color and unselected -> reusable component
import SwiftUI
// instead of grid or lazyvgrid import swiftfulUI framework
import SwiftfulUI
import SwiftfulRouting

//observable final class SpotifyHomeViewModel {} create let router: anyrouter and do all vars in here without state. viewModel.product snstead of products. haveviewmodel for this home view. getData() inside viewModel

struct SpotifyHomeView: View {
    
    @Environment(\.router) var router
    
    @State private var currentUser: User? = nil
    @State private var selectedCategory: Category? = nil
    @State private var products: [Product] = []
    @State private var productRows: [ProductRow] = []
    
    var body: some View {
        ZStack {
            Color.spotifyBlack.ignoresSafeArea()
            
            ScrollView(.vertical) {
                LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                    Section {
                        
                        VStack(spacing: 16) {
                            // for few cells NonLazyVGrid
                            recentsSection
                                .padding(.horizontal, 16)
                            
                            // control M to format under one line
                            if let product = products.first {
                                newReleaseSection(product: product)
                                    .padding(.horizontal, 16)
                            }
                            
                            listRows
                            
                        }
                        //.padding(.horizontal, 16)
                        
//                        ForEach(0..<20) { _ in
//                            Rectangle()
//                                .frame(width: 200, height: 200)
//                        }
                    } header: {
                        header
                    }
                }
                .padding(.top, 8)
                
            }
            .scrollIndicators(.hidden)
            .clipped()
            
        }
        // task better than onAppear with async code
        .task {
            await getData()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
    
    private func getData() async {
        // so it doesnt reload or refetch if it already has data cause it changes a bit
        guard products.isEmpty else { return }
        do {
            currentUser = try await DatabaseHelper().getUsers().first
            products = try await Array(DatabaseHelper().getProducts().prefix(8))
            
            var rows: [ProductRow] = []
            let allBrands = Set(products.map({ $0.brand }))
            // inside a set to remove duplicates in array ^ sets cannot have duplicates of same value
            for brand in allBrands {
                //let products = self.products.filter({ $0.brand == brand })
                // putting all of products in each row by commenting out ^^^ so it looks better and not just 2 items per row.
                rows.append(ProductRow(title: brand.capitalized, products: products))
            }
            productRows = rows
            
        } catch {
            
        }
    }
    
    private var header: some View {
        HStack(spacing:0) {
            
            ZStack {
                if let currentUser {
                    ImageLoaderView(urlString: currentUser.image)
                        //.frame(width: 30, height: 30)
                        .background(Color.white)
                    // bg in case image is bleeding through you can see white circle
                        .clipShape(Circle())
                        .onTapGesture {
                            router.dismissScreen()
                        }
                }
            }
            .frame(width: 35, height: 35)
    
            ScrollView(.horizontal) {
                HStack(spacing:8) {
                    // no id cause identifiable but string so id is self cause hashable
                    ForEach(Category.allCases, id:
                        \.self) { category in
                        // IF I KNOW ALL CATEGORIES USE ENUM IF NOT BECAUSE FETCH THEN USE STRUCT
                        SpotifyCategoryCell(
                            title: category.rawValue.capitalized,
                            isSelected: category == selectedCategory
                        )
                        .onTapGesture {
                            selectedCategory = category
                        }
                    }
                }
                .padding(.horizontal, 16)
                // scrolls closer to image
            }
            .scrollIndicators(.hidden)
        }
        .padding(.vertical, 24)
        .padding(.leading, 8)
        .frame(maxWidth: .infinity)
        .background(Color.spotifyBlack)

    }
    
    private var recentsSection: some View {
        NonLazyVGrid(columns: 2, alignment: .center, spacing: 10, items: products) { product in
            if let product {
                SpotifyRecentsCell(imageName: product.firstImage, title: product.title)
                    .asButton(.press) {
                        goToPlaylistView(product: product)
                    }
            }
        }

    }
    
    private func goToPlaylistView(product: Product) {
        guard let currentUser else { return }
        router.showScreen(.push) { _ in
            SpotifyPlaylistView(product: product, user: currentUser)
        }
    }
    
    private func newReleaseSection(product: Product) -> some View {
        // made it reusable so we can pull whatever in screen and not stuck with the component
        SpotifyNewReleaseCell(
            imageName: product.firstImage,
            headline: product.brand,
            subheadline: product.category,
            title: product.title,
            subtitle: product.description,
            onAddToPlaylistPressed: {
                
            },
            onPlayPressed: {
                goToPlaylistView(product: product)
            }
        )

    }
    
    private var listRows: some View {
        ForEach(productRows) { row in
            VStack(spacing: 8) {
                Text(row.title)
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.spotifyWhite)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                
                ScrollView(.horizontal) {
                    HStack(alignment: .top, spacing: 16) {
                        ForEach(row.products) { product in
                            ImageTitleRowCell(imageSize: 120, imageName: product.firstImage, title: product.title)
                                .asButton(.press) {
                                    goToPlaylistView(product: product)
                                }
                        }
                    }
                    .padding(.horizontal, 16)
                    // scrollview starts with padding but items go all the way out of the screen with padding here
                }
                .scrollIndicators(.hidden)
            }
        }
    }

}

#Preview {
    RouterView { _ in
        SpotifyHomeView()
    }
}
