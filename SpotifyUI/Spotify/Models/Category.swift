//
//  Category.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 4/3/26.
//

import Foundation

// IF I KNOW ALL CATEGORIES USE ENUM IF NOT BECAUSE FETCH THEN USE STRUCT

// case iterable so we can make an array to loop onto all of these
enum Category: String, CaseIterable {
    case all, music, podcasts, audiobooks
}
