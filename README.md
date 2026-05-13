# NotifiableAI Golf Demo

Golf-specific test app for the
[NotifiableAI](https://github.com/futureworkshops/notifiable-rails) push and
on-device decisioning SDK. Sits parallel to the generic SDK demo at
`../NotifiableAI-iOS/` — exists to exercise `NotifiableDecide` against real
tournament data, candidate generators, location, and walking-distance
heuristics without polluting the kit with domain assumptions.

This is a scaffold. The skeleton has:

- Xcode project for a SwiftUI iOS app (`GolfDemo` scheme, bundle ID
  `com.futureworkshops.GolfDemo`).
- Local SwiftPM dependency on `NotifiableKit` from `../NotifiableAI-iOS/`.
- A minimal `ContentView` confirming the kit imports.

Real golf features still to add:

- `GolfCandidateGenerator` conforming to `NotifiableDecide.CandidateGenerator`.
- Live tournament data adapter.
- `CoreLocation` + `MKDirections` for walking-distance computation, surfaced
  as candidate `attributes` (`walkingMinutes`, `latitude`, `longitude`).
- Course view, leaderboard, follow-player UI.

## Requirements

- Xcode 16.3+
- iOS 18+ at runtime (Foundation Models guided generation needs iOS 26+)
- Sibling clone of `NotifiableAI-iOS` at `../NotifiableAI-iOS/`

## Running

```sh
git clone https://github.com/FutureWorkshops/NotifiableAI-Golf-Demo.git
cd NotifiableAI-Golf-Demo
open GolfDemo.xcodeproj
```

For day-to-day dev where you're editing the kit alongside the demo, this is
already set up — the `XCLocalSwiftPackageReference` points at
`../NotifiableAI-iOS/`. When you cut a kit release, swap it for an
`XCRemoteSwiftPackageReference` to GitHub if you'd rather pin to a version.

## License

[MIT](LICENSE) © 2026 Future Workshops
