//
//  LocalStore.swift
//  Scroll
//
//  Thin wrapper over UserDefaults. Keep flat; grow as later milestones
//  need more persisted values (lifetime points, loopsCompleted, mute, etc.).
//

import Foundation

enum LocalStore {
    private enum Keys {
        static let displayName = "scroll.displayName"
        static let hasOnboarded = "scroll.hasOnboarded"
    }

    private static var defaults: UserDefaults { .standard }

    static var displayName: String? {
        get { defaults.string(forKey: Keys.displayName) }
        set { defaults.set(newValue, forKey: Keys.displayName) }
    }

    static var hasOnboarded: Bool {
        get { defaults.bool(forKey: Keys.hasOnboarded) }
        set { defaults.set(newValue, forKey: Keys.hasOnboarded) }
    }
}
