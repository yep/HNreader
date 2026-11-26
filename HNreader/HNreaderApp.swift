//
//  HNreaderApp.swift
//  HNreader
//

import SwiftUI

@main
struct HNreaderApp: App {
    init() {
        URLCache.shared.removeAllCachedResponses()
    }

    var body: some Scene {
        WindowGroup {
            MainView()
        }
    }
}
