# Beer 🍺
A nostalgic tilt-to-drink iPhone app built with SwiftUI and Core Motion.

## Features
- Tilt iPhone toward yourself to sip; tilt back to refill.
- Animated beer, foam and bubbles; haptic feedback.
- No network, camera, microphone, login or analytics.

## Build
Install XcodeGen (`brew install xcodegen`), run `xcodegen generate`, open `Beer.xcodeproj` in Xcode and run on a physical iPhone.

## Feather installation
GitHub Actions builds an **unsigned IPA** named `Beer-unsigned.ipa`, packaged for importing into Feather. Download it from the latest successful workflow run under Artifacts, then import it into Feather and sign it with your configured Apple Developer certificate and provisioning profile.

Bundle ID: `com.rmasinev24.Beer`. The IPA is intentionally unsigned; Feather performs the signing. Never commit signing material.


CI workflow is configured in `.github/workflows/ios.yml`.
