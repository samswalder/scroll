# Scroll

An ironic iOS app about infinite scrolling. You scroll, you earn points, the void shifts color, and when you stop, it shames you.

Design spec: [PLAN.md in samswalder/javanoid@claude/scroll-app-planning-Xx1MM](https://github.com/samswalder/javanoid/blob/claude/scroll-app-planning-Xx1MM/PLAN.md).

## Requirements

- Xcode 15+ (tested with 26.x)
- iOS 17+ target

## Getting started

```sh
open Scroll.xcodeproj
```

Pick an iOS Simulator and hit **Run**. First launch asks for a display name; subsequent launches skip straight to the placeholder void.

## Firebase

The backend (Firestore leaderboard + Anonymous Auth) is **not yet wired**. The app runs fine without it. When ready to set it up, follow [`FIREBASE_SETUP.md`](./FIREBASE_SETUP.md) — it covers creating the console project, adding the SPM package, and dropping in `GoogleService-Info.plist` (which is gitignored).

## Milestones

See the design spec. Currently complete:

- [x] **M1** — Xcode skeleton, Firebase stub, name entry screen
- [ ] M2 — Scroll engine + velocity points + HUD
- [ ] M3 — Color engine + Metal grain shader + loop counter
- [ ] M4 — Session lifecycle (KEEP SCROLLING countdown)
- [ ] M5 — Ding scheduler (audio + haptics)
- [ ] M6 — Shame popup
- [ ] M7 — Leaderboard (Firestore + rank query + pull-down UI)
- [ ] M8 — Settings + iPad polish + App Store assets

## Project layout

```
Scroll/
├── ScrollApp.swift          # @main entry
├── Models/                  # domain state (UserIdentity; ScoreState/ColorEngine/etc. land in later milestones)
├── Views/                   # SwiftUI views
├── Services/                # FirebaseConfigurator; AudioPlayer/HapticsEngine/LeaderboardClient land later
├── Persistence/             # UserDefaults wrapper
├── Shaders/                 # (M3) Metal grain shader
└── Resources/               # (M5) ding.wav
```
