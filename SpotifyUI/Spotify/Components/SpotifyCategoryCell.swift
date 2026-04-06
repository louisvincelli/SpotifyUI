//
//  SpotifyCategoryCell.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 4/3/26.
//

import SwiftUI

struct SpotifyCategoryCell: View {
    
    var title: String = "Music"
    var isSelected: Bool = false
    
    var body: some View {
        Text(title)
            .font(.callout)
        // fram eminwidth of 35 so all isnt so small
            .frame(minWidth: 35)
            //.foregroundStyle(.red)
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .themeColors(isSelected: isSelected)
            .cornerRadius(16)
    }
}

extension View {
    func themeColors(isSelected: Bool) -> some View {
        self
            .background(isSelected ? .spotifyGreen : .spotifyDarkGray)
            .foregroundStyle(isSelected ? .spotifyBlack : .spotifyWhite)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        
        VStack(spacing: 40) {
            SpotifyCategoryCell(title: "title goes here")
            SpotifyCategoryCell(title: "title goes here", isSelected: true)
            SpotifyCategoryCell(isSelected: true)
        }
    }
}
