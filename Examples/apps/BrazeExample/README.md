# BrazeExample

Manual test app for the HightouchBraze plugin.

The workspace builds `HightouchBraze` from this repository. The app uses
`Hightouch` from `events-sdk-swift` and adds `BrazeKit` and `BrazeUI` for its native
integration and in-app message presentation.

## Setup

1. Open `BrazeExample.xcworkspace` in Xcode 26 or later so Xcode can find the local adapter package.
2. In `BrazeExample/AppDelegate.swift`, replace `BRAZE_API_KEY` and `HT_WRITE_KEY` with a Braze SDK API key and a Hightouch write key.
3. Run the BrazeExample scheme from Xcode.

`perOrder` at the top of `AppDelegate.swift` defaults to `false` (one Braze purchase per product). Set it to `true` and relaunch to log one purchase per order.

Use `purchaseDetection` to select event names or a matcher, and `purchaseGrouping` to select per-product purchases with SKU/name identifiers or one purchase per order. For legacy mappings, use `transformPurchase` and convert only the fields that need string values.

## Checking results

Confirm attributes, custom events, and purchases on the Braze user profile, and watch the Xcode console.
