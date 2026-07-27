# SevenSeas

A SwiftUI iOS app that surfaces sailboat-themed photos from the Unsplash API, built as a Clean Architecture practice project (Domain / Data / Presentation layers with protocol-based dependency inversion throughout).

## Features

- **Today** — an App Store "Today"-tab-style feed of full-width sailboat photo cards, with sponsored photos woven in asynchronously as you scroll (configurable insertion frequency, never blocking the main feed, never reserving empty slots).
- **Detail** — tap any photo for the full image, description, live view/download/like statistics, and a horizontal "More from this user" strip.
- **Roulette** — a slot-machine-style random photo picker that spins through the sailboat search pool with haptic feedback on each tick and a success buzz on landing.

## Requirements

- iOS 17.6+
- An [Unsplash API](https://unsplash.com/developers) access key (free Demo tier: 50 requests/hour)

## Setup

1. Clone the repo and open `SevenSeas.xcodeproj` in Xcode.
2. Create an app on [unsplash.com/developers](https://unsplash.com/oauth/applications) to get an Access Key.
3. Create `SevenSeas/Data/Networking/Secrets.swift` (see below) — this file is gitignored and never committed.
4. Build and run.

### Secrets.swift

The Unsplash access key is read by `UnsplashAPIClient` from a `Secrets` enum that isn't checked into git. Create this file yourself at `SevenSeas/Data/Networking/Secrets.swift`:

```swift
//
//  Secrets.swift
//  SevenSeas
//

import Foundation

enum Secrets {
    static let unsplashAccessKey = "YOUR_UNSPLASH_ACCESS_KEY"
}
```

Replace `YOUR_UNSPLASH_ACCESS_KEY` with your own key from the Unsplash developer dashboard. `.gitignore` already excludes both `Secrets.swift` and `Secrets.xcconfig`, so this file stays local to your machine.

## Dependencies

- [Nuke / NukeUI](https://github.com/kean/Nuke) — image loading and caching, added via Swift Package Manager.

## Author

Andrii Vysher