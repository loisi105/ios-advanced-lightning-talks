# SwiftData

<!-- Replace everything in this file. Keep it short. -->

**Team:** Vanessa Berger ([@VaneBerger](https://github.com/VaneBerger)), Sandra Sollberger ([@sssnadra](https://github.com/sssnadra))

**Slides:** [slides.pdf](slides.pdf)
**Demo video:** [YouTube](https://youtube.com/shorts/nw3w_t4xNC4?feature=share)

## What is it?

SwiftData is an Apple framework for storing and managing persistent data locally. It integrates with SwiftUI and allows data models to be defined directly in Swift.

## When would you use it?

- Storing favorites or bookmarks locally
- Persisting structured data across app launches
- Making selected data available offline
- Managing persistent data in SwiftUI applications

## What the demo shows

We integrated SwiftData into our existing real estate app, Immotom.

Users can add and remove listings from their favorites. The favorites remain available after restarting the app. If the backend is unavailable, locally stored favorites are still displayed with reduced information.

The implementation uses:

- `@Model` to define the data model
- `@Attribute(.unique)` to prevent duplicate favorites
- `ModelContainer` to configure persistent storage
- `ModelContext` to insert, delete and save data
- `@Query` to retrieve favorites and automatically update the UI

## How to run it

1. Open `Demo/Immotom.xcodeproj`.
2. Choose an iPhone simulator.
3. Press Run.

**Needs:** Xcode 27.2, iOS 26.1 or later, no physical device required.

A running Immotom backend at `http://localhost:8082` is required to load listings and add new favorites. Previously saved favorites remain available offline.

The linked demo video shows the complete SwiftData functionality.

## What was hard?

- Replacing the previous UserDefaults-based favorite storage with SwiftData.
- Combining locally stored favorites with listing data retrieved from the backend.
- Handling situations where the backend is unavailable.
- Keeping the existing TipKit functionality while changing the persistence mechanism.
- Testing persistence and handling potential saving errors.

## Learn more

- [Apple documentation](https://developer.apple.com/documentation/swiftdata/)
- [WWDC23 - Meet SwiftData](https://developer.apple.com/videos/play/wwdc2023/10187/)
- [WWDC23 - Build an app with SwiftData](https://developer.apple.com/videos/play/wwdc2023/10154/)
