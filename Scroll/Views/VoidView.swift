//
//  VoidView.swift
//  Scroll
//
//  Placeholder for milestone 2. Just shows the user's name on a plain
//  background so we can verify onboarding persists. Real infinite scroll
//  comes next milestone.
//

import SwiftUI

struct VoidView: View {
    @Environment(UserIdentity.self) private var identity

    var body: some View {
        ZStack {
            Color(white: 0.08).ignoresSafeArea()

            VStack(spacing: 12) {
                Text("hi, \(identity.displayName)")
                    .font(.title2)
                    .foregroundStyle(.white.opacity(0.8))
                Text("the void arrives in milestone 2")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.4))
            }
        }
    }
}

#Preview {
    let identity = UserIdentity()
    identity.setName("previewer")
    return VoidView().environment(identity)
}
