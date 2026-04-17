//
//  RootView.swift
//  Scroll
//
//  Top-level branching between first-launch name entry and the main void.
//

import SwiftUI

struct RootView: View {
    @Environment(UserIdentity.self) private var identity

    var body: some View {
        Group {
            if identity.hasOnboarded {
                VoidView()
            } else {
                NameEntryView()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: identity.hasOnboarded)
    }
}

#Preview("Onboarded") {
    let identity = UserIdentity()
    identity.setName("sam")
    return RootView().environment(identity)
}

#Preview("First launch") {
    RootView().environment(UserIdentity())
}
