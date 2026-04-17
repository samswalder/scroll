//
//  NameEntryView.swift
//  Scroll
//
//  First-launch blocking screen. Collects a display name, then flips
//  `UserIdentity.hasOnboarded` so RootView switches to VoidView.
//

import SwiftUI

struct NameEntryView: View {
    @Environment(UserIdentity.self) private var identity

    @State private var name: String = ""
    @FocusState private var focused: Bool

    private static let maxLength = 20

    private var trimmed: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canContinue: Bool {
        !trimmed.isEmpty && trimmed.count <= Self.maxLength
    }

    var body: some View {
        ZStack {
            Color(white: 0.08).ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                VStack(spacing: 8) {
                    Text("Scroll")
                        .font(.system(size: 64, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text("Pick a name for the leaderboard.")
                        .font(.callout)
                        .foregroundStyle(.white.opacity(0.6))
                }

                TextField("", text: $name, prompt: Text("your name").foregroundStyle(.white.opacity(0.4)))
                    .font(.title2)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .submitLabel(.done)
                    .focused($focused)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.white.opacity(0.08))
                    )
                    .padding(.horizontal, 48)
                    .onSubmit(commit)
                    .onChange(of: name) { _, new in
                        if new.count > Self.maxLength {
                            name = String(new.prefix(Self.maxLength))
                        }
                    }

                Button(action: commit) {
                    Text("Continue")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(canContinue ? Color.white : Color.white.opacity(0.25))
                        )
                }
                .disabled(!canContinue)
                .padding(.horizontal, 48)

                Spacer()
                Spacer()
            }
        }
        .onAppear { focused = true }
    }

    private func commit() {
        guard canContinue else { return }
        identity.setName(trimmed)
    }
}

#Preview {
    NameEntryView()
        .environment(UserIdentity())
}
