# Buildio <a href="https://apps.apple.com/ua/app/buildio-bitrise-client/id1598605988"><img src="https://github.com/sergeykhliustin/buildio/blob/main/readme_resources/appstore.png" height="20"></a>


### Buildio is an unofficial client for [Bitrise CI](https://bitrise.io) built for iOS, iPadOS and macOS platforms

Features: lightweight, multiaccount support, notifications and more

Written on Swift + SwiftUI

### Bugs and feature requests
Please feel free to [create an issue](https://github.com/sergeykhliustin/buildio/issues)

And welcome to contribute!

### Contact
buildioapps@gmail.com

### Development

Use Xcode 27.2 or later with Swift 6.4. The app supports iOS/iPadOS 16+ and Mac Catalyst.

```sh
make bootstrap
make resolve
open Buildio.xcworkspace
```

Select the `Buildio` scheme and an iOS simulator, then Run. For physical devices and distribution, select your own signing team in Xcode or configure ignored `Config/Local.xcconfig`.

The Xcode project is maintained directly. Application modules live in the local Swift package at `Modules/Package.swift`. SwiftPM manages external dependencies, and the workspace's `Package.resolved` records exact resolved versions. Compilation caching is enabled for Debug and Release.

Firebase configuration is optional: a local `Shared/GoogleService-Info.plist` is copied into the app only when present. Keep it untracked.

- `make build`: build for the iOS Simulator.
- `make lint`: run the required SwiftLint version (recorded in `.swiftlint-version`).

Legacy UI snapshot tests remain in `BuildioUITests/`; they are not currently connected to a test target.

### Dependencies

Swift Package Manager manages Firebase, FlowStacks, Inject, KeychainAccess, Kingfisher, MarkdownUI, Rainbow, Swift Async Algorithms, and SwiftUI Introspect. See [Modules/Package.swift](Modules/Package.swift) for version requirements.

### Privacy policy
App does not collect or store any user information or data except for storing access token in Keychain

![Image](Shared/app_icon.png)
