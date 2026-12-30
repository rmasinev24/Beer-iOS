# Beer 🍺
A nostalgic tilt-to-drink iPhone app built with SwiftUI and Core Motion.

## Features
- Tilt iPhone toward yourself to sip; tilt back to refill.
- Animated beer, foam and bubbles; haptic feedback.
- No network, camera, microphone, login or analytics.

## Build
Install XcodeGen (`brew install xcodegen`), run `xcodegen generate`, open `Beer.xcodeproj` in Xcode and run on a physical iPhone.

## Signed IPA (GitHub Actions)
Add repository Actions secrets:
- `IOS_CERTIFICATE_BASE64`: base64-encoded Apple Distribution .p12
- `IOS_CERTIFICATE_PASSWORD`: p12 password
- `IOS_PROVISION_PROFILE_BASE64`: base64-encoded Ad Hoc provisioning profile
- `IOS_TEAM_ID`: 10-character Team ID
- `KEYCHAIN_PASSWORD`: temporary CI keychain password

Bundle ID: `com.rmasinev24.Beer`. Ad Hoc profile must include your iPhone UDID. Never commit signing material.


CI workflow is configured in `.github/workflows/ios.yml`.
