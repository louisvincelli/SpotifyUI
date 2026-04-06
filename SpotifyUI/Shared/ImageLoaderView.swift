//
//  ImageLoaderView.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 3/29/26.
//

import SwiftUI
import SDWebImageSwiftUI

struct ImageLoaderView: View {
    
    // no let because it requires initializer, var then implied init in struct, and just passing values below in preview or default value.
    var urlString: String = Constants.randomImage
    var resizingMode: ContentMode = .fill
    
    var body: some View {
        Rectangle()
            .opacity(0.001)
            .overlay(
                WebImage(url: URL(string: urlString))
                    .resizable()
                    .indicator(.activity)
                    .aspectRatio(contentMode: resizingMode)
                    .allowsHitTesting(false)
            )
        // even tho clipped image still rendering outside of border even though you cant see so allowshit testing false. only rectangle tapable.
            .clipped()
    }
}

#Preview {
    ImageLoaderView()
        .cornerRadius(30)
        .padding(40)
        .padding(.vertical, 60)
}
