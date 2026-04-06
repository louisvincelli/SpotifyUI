//
//  SpotifyUIApp.swift
//  SpotifyUI
//
//  Created by Louis Vincelli on 3/29/26.
//

import SwiftUI
import SwiftfulRouting

@main
struct SpotifyUIApp: App {
    var body: some Scene {
        WindowGroup {
            RouterView { _ in
                ContentView()
            }
        }
    }
}

// swipe left to go back from stack overflow, UIKit though.
extension UINavigationController: UIGestureRecognizerDelegate {
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }
    
    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1
    }
}
