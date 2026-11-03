# Repository Guidelines

## Project Structure & Module Organization

Buildio is a Swift 6/SwiftUI Bitrise client targeting iOS/iPadOS 16+ and Mac Catalyst.

- `Shared/`: app entry point, app delegate, and asset catalog.
- `Modules/Features/`: screens grouped by feature, such as `Apps`, `Builds`, and `Auth`.
- `Modules/Core/`: API clients, models, dependency interfaces, coordinator, data providers, and analytics. Demo responses live in `Core/API/DemoData/`.
- `Modules/UI/`: shared components, themes, and page abstractions.
- `BuildioUITests/Sources/`: UI tests and `Screens/__Snapshots__/` reference images.
- `Buildio.xcodeproj/` and `Buildio.xcworkspace/`: native Xcode project and workspace.
- `Modules/Package.swift`: local module graph and external dependencies; resolved versions are committed in the workspace's `Package.resolved`.
- `Config/`: build settings and compilation caching.

## Build, Test, and Development Commands

- `make bootstrap`: installs SwiftLint and writes the pre-commit hook. The required version is in `.swiftlint-version`.
- `make resolve`: resolves SwiftPM dependencies for the app workspace.
- `open Buildio.xcworkspace`: open Xcode; select `Buildio` and a simulator, then use Run.
- `make build`: builds the app for the iOS Simulator.
- `make lint`: checks source directories with the required SwiftLint version.

## Coding Style & Naming Conventions

Use four-space indentation, `UpperCamelCase` types, and `lowerCamelCase` members. Follow pairs such as `AppsPage.swift` and `AppsPageModel.swift`. Reuse page abstractions, dependency protocols, components, and themes. Use the shared `logger` instead of `print`. Follow `.swiftlint.yml`; run `make lint` before submitting changes. The pre-commit hook uses the same script.

## Testing Guidelines

Existing tests use XCTest/XCUITest and SnapshotTesting, with `*ScreenTests` classes and methods such as `testSnapshotLight` and `testSnapshotDark`. Review both appearances when updating reference images.

The workspace currently has no test target or SnapshotTesting dependency; helpers reference the former `BuildioLogic` module. Restore test wiring and update imports before using Xcode's Test action. No coverage threshold is configured. Report executed checks and manually verify affected screens on iPhone, iPad, and Mac Catalyst as applicable.

## Commit & Pull Request Guidelines

History uses short descriptive subjects, such as `Fix snapshots`, without a consistent Conventional Commits prefix. Keep commits focused. PRs should describe behavior changes, link relevant issues, list verification and limitations, and include screenshots for UI changes.

## Security & Configuration

This repository is public: never commit secrets, personal paths, local identifiers, or private URLs. Keep tokens in Keychain and out of logs and fixtures. Keep personal signing settings in ignored `Config/Local.xcconfig` and Firebase configuration untracked. Use demo data for UI checks.
