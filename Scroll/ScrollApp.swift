//
//  ScrollApp.swift
//  Scroll
//

import SwiftUI

@main
struct ScrollApp: App {
    @State private var identity = UserIdentity()

    init() {
        FirebaseConfigurator.bootstrap()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(identity)
                .preferredColorScheme(.dark)
        }
    }
}
