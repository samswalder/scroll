//
//  FirebaseConfigurator.swift
//  Scroll
//
//  Firebase is optional for milestone 1. The `#if canImport` guard lets the
//  app build and run today without any SPM dependency present. When the
//  user adds firebase-ios-sdk via Xcode (File > Add Package Dependencies),
//  AND drops `GoogleService-Info.plist` into the `Scroll/` source folder,
//  this configures it automatically on next launch. No code changes needed.
//
//  See FIREBASE_SETUP.md for the console + SPM setup walkthrough.
//

import Foundation
import os

enum FirebaseConfigurator {
    private static let log = Logger(subsystem: "com.scrollapp.ios", category: "firebase")

    static func bootstrap() {
        guard Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil else {
            log.info("GoogleService-Info.plist not found — running without backend.")
            return
        }

        #if canImport(FirebaseCore)
        FirebaseCore.FirebaseApp.configure()
        log.info("Firebase configured.")

        #if canImport(FirebaseAuth)
        // Best-effort anonymous sign-in. Real uid wiring lives in milestone 7.
        FirebaseAuth.Auth.auth().signInAnonymously { result, error in
            if let error {
                log.error("Anonymous sign-in failed: \(error.localizedDescription, privacy: .public)")
            } else if let uid = result?.user.uid {
                log.info("Anonymous sign-in ok, uid=\(uid, privacy: .public)")
            }
        }
        #endif
        #else
        log.info("GoogleService-Info.plist present but FirebaseCore SPM not added — skipping configure().")
        #endif
    }
}

#if canImport(FirebaseCore)
import FirebaseCore
#endif
#if canImport(FirebaseAuth)
import FirebaseAuth
#endif
