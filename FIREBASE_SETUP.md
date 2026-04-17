# Firebase setup

The app uses Firebase for two things:

1. **Anonymous Auth** — stable per-install `uid` used as the leaderboard document key.
2. **Firestore** — single `scores` collection holding the leaderboard.

Until you finish every step below, the app runs fine without a backend (you'll see `GoogleService-Info.plist not found — running without backend.` in the Xcode console).

## 1. Create the Firebase project

1. Go to <https://console.firebase.google.com/> → **Add project**.
2. Name it whatever you want (e.g. `scroll-app`). Disable Analytics if you don't care — saves one setup step.
3. Once created: in the project overview, click the **iOS+** icon to register an iOS app.
   - **Bundle ID:** `com.scrollapp.ios` *(must match — this is the ID in `project.pbxproj`)*
   - **App nickname:** optional
   - **App Store ID:** leave blank
4. Download `GoogleService-Info.plist`. **Do not commit it.**

## 2. Drop the plist into the app bundle

1. Move the downloaded file to:
   ```
   Scroll/Scroll/GoogleService-Info.plist
   ```
   (sits next to `ScrollApp.swift`)
2. In Xcode, the file system synchronized group auto-picks it up — no need to drag into the project navigator.
3. Verify it's in `.gitignore` (it is) with `git status` — it should NOT appear as an untracked file.

## 3. Add the Firebase SPM package to Xcode

1. In Xcode: **File → Add Package Dependencies…**
2. URL: `https://github.com/firebase/firebase-ios-sdk.git`
3. Dependency Rule: **Up to Next Major Version**, starting at **11.0.0** (or the latest 11.x).
4. Click **Add Package**.
5. Select these products for the `Scroll` target:
   - `FirebaseAuth`
   - `FirebaseFirestore`
6. Click **Add Package**. First resolution takes a few minutes.
7. Commit the updated `Package.resolved` (lives under `Scroll.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/`).

Once SPM resolves, `#if canImport(FirebaseCore)` in `Services/FirebaseConfigurator.swift` flips on and `FirebaseApp.configure()` runs at launch.

## 4. Enable Anonymous Auth

Firebase console → **Build → Authentication → Get started → Sign-in method** → enable **Anonymous**.

## 5. Create Firestore

Firebase console → **Build → Firestore Database → Create database**.

- Mode: **Production**
- Location: pick the region nearest you (e.g. `europe-west3` or `us-central1`). **This cannot be changed later.**

### Security rules (paste into the Rules tab)

These are the intended rules for v1 — locked down so each user can only touch their own doc, and leaderboard reads are public:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /scores/{uid} {
      allow read: if true;
      allow create, update: if request.auth != null
        && request.auth.uid == uid
        && request.resource.data.uid == uid
        && request.resource.data.displayName is string
        && request.resource.data.displayName.size() <= 20
        && request.resource.data.bestSessionPoints is int
        && request.resource.data.lifetimePoints is int
        && request.resource.data.loopsCompleted is int;
      allow delete: if false;
    }
  }
}
```

Tighten further in milestone 7 if we add anti-cheat checks (e.g. monotonic lifetime counter).

## 6. Verify

- Launch the app. Console should log:
  - `Firebase configured.`
  - `Anonymous sign-in ok, uid=<some long id>`
- Kill and relaunch → `uid` stays the same.
- Firebase console → Authentication → Users should show an anonymous user.
- No crash, no red errors.

You're good.
