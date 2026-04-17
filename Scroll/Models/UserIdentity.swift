//
//  UserIdentity.swift
//  Scroll
//
//  Who the user is to the app. Local-only for milestone 1; Firebase
//  Anonymous Auth `uid` gets wired in at milestone 7 (leaderboard).
//

import Foundation
import Observation

@Observable
final class UserIdentity {
    private(set) var displayName: String
    private(set) var hasOnboarded: Bool

    // TODO(M7): populate from Auth.auth().currentUser?.uid
    var uid: String? = nil

    init() {
        self.displayName = LocalStore.displayName ?? ""
        self.hasOnboarded = LocalStore.hasOnboarded
    }

    /// Commits a chosen display name and marks onboarding complete.
    /// Caller is responsible for trimming/validating; this just persists.
    func setName(_ name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        displayName = trimmed
        hasOnboarded = true
        LocalStore.displayName = trimmed
        LocalStore.hasOnboarded = true
    }
}
