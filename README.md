# HightouchBraze

`HightouchBraze` forwards Hightouch events to the Braze Swift SDK on the device.

## Install

In Xcode, add `https://github.com/ht-sdks/events-sdk-swift-braze.git` starting at
`1.0.0` and select `HightouchBraze` for your app target. Use `Hightouch` from
`events-sdk-swift` `2.x`.

For a Swift package, declare both package dependencies if your target imports
both modules:

```swift
.package(url: "https://github.com/ht-sdks/events-sdk-swift.git", from: "2.0.0"),
.package(url: "https://github.com/ht-sdks/events-sdk-swift-braze.git", from: "1.0.0"),
```

Add these products to the target's dependencies:

```swift
.product(name: "Hightouch", package: "events-sdk-swift"),
.product(name: "HightouchBraze", package: "events-sdk-swift-braze"),
```

### Upgrade from the bundled plugin

When upgrading `events-sdk-swift` from `1.x` to `2.x`, remove its `HightouchBraze`
product from your target and add the product from this package. Keep your existing
imports, `BrazeDestination` setup, and any Braze UI dependencies.

## Requirements

The adapter supports iOS, tvOS, Mac Catalyst, and visionOS. The package requires
Swift tools 5.9 or later and supports Braze SDK versions `12.0.0..<19.0.0`.
Braze 18.x binaries require Xcode 26 or later. The package is distributed as
SwiftPM source through its own version tags.

## Configure the destination

Register `BrazeDestination` after initializing your Hightouch client.

```swift
import Hightouch
import HightouchBraze

analytics.add(plugin: BrazeDestination(
    apiKey: "BRAZE_SDK_API_KEY",
    endpoint: "sdk.iad-03.braze.com"
))
```

Purchase events must supply a `currency` that normalizes to three uppercase ASCII
letters (`[A-Z]{3}`). Codes are trimmed and uppercased; Braze determines which
currency codes it supports. To use an explicit fallback for missing or invalid values, pass
`options: .init(defaultCurrency: "USD")` when creating the destination. There is
no implicit currency default. Invalid purchases without a valid fallback are
rejected and reported to `Configuration.errorHandler` as
`AnalyticsError.pluginError(BrazeDestinationError)`; `track` itself is nonthrowing.
The same validation applies to currencies returned by `transformPurchase`.

Each product must also supply a finite `price`. Whole-order purchases (including
events without products) require `revenue` (or `total` if revenue is absent).
Omitted quantities default to `1` in both modes; supplied quantities must be
integers from 1 to 100. Complete numeric strings and an explicitly supplied zero
price are accepted. Missing prices and invalid values are rejected through the
same error handler. Prices and quantities returned by `transformPurchase` are also validated.

To use Braze's default in-app messages or Content Cards UI, add `BrazeUI` to your
app target. See [BrazeExample](Examples/apps/BrazeExample) for setup.
