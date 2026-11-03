# Learn Flutter 💙

<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Flutter Version](https://img.shields.io/badge/Flutter-3.44+-02569B.svg?logo=flutter)](https://flutter.dev)
[![CI](https://github.com/TheLearningHubOrg/learn-flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/TheLearningHubOrg/learn-flutter/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/TheLearningHubOrg/learn-flutter)](https://github.com/TheLearningHubOrg/learn-flutter/releases)
[![Dart](https://img.shields.io/badge/Dart-3.12+-0175C2.svg?logo=dart)](https://dart.dev)
[![Material 3](https://img.shields.io/badge/UI-Material%203-purple.svg)](https://docs.flutter.dev/ui/design/material)

**From your first `flutter create` to staff-level Flutter: the rendering pipeline, layout, state, navigation, testing, performance and release, taught with one runnable Dart app.**  
Widget, Element and RenderObject trees, the constraints layout protocol, `setState` and `InheritedWidget` internals, Impeller, isolates, platform channels and FFI, and shipping to mobile, desktop and web.

[Getting Started](#1-stage-1-toolchain-project-anatomy--the-rendering-model) • [Widgets & Layout](#2-stage-2-widgets-layout--composition) • [State](#3-stage-3-state--reactivity) • [Navigation & Async](#4-stage-4-navigation-async--dependency-injection) • [Forms, HTTP & Testing](#5-stage-5-forms-networking-persistence--testing) • [Performance & Release](#6-stage-6-performance-accessibility--release) • [Interview Prep](#7-stage-7-staff-flutter-engineer-interview-handbook--cheatsheet)

<br/>

<a href="https://www.buymeacoffee.com/manthanank">
  <img src="public/bmc-button.svg" alt="Buy Me A Coffee" width="180">
</a>

</div>

---

**Language used in this guide.** Every example, the starter project and its tests are written in **Dart**, the only language Flutter UI code is written in. The framework, the tooling (`flutter`, `dart`, `pub`) and the test runner (`flutter_test`) are all Dart-first. Where a later stage reaches into the host platform (platform channels, Pigeon, FFI), the native side is shown in the platform's own language: Kotlin for Android, Swift for iOS and macOS, and C for FFI.

**Starter project.** The repository root is a working Flutter app (`lib/`, `test/`, `pubspec.yaml`). It demonstrates Stages 1-3: composition, the layout protocol, local state with `setState`, shared state with `ChangeNotifier` and `InheritedNotifier`, keys and immutable models. Run it with:

```bash
flutter pub get
flutter run -d chrome        # or -d macos, -d windows, -d linux, or a device id
flutter test                 # 16 unit and widget tests
```

---

## 🗺️ 7-Stage Pedagogical Roadmap

```mermaid
flowchart LR
    S1["Stage 1: Toolchain & Rendering Model"] --> S2["Stage 2: Widgets & Layout"]
    S2 --> S3["Stage 3: State & Reactivity"]
    S3 --> S4["Stage 4: Navigation, Async & DI"]
    S4 --> S5["Stage 5: Forms, HTTP & Testing"]
    S5 --> S6["Stage 6: Performance & Release"]
    S6 --> M["Masterclasses M1-M5"]
    M --> S7["Stage 7: Staff Interview Handbook"]
```

| Stage | Focus Domain | Core Concepts & Engineering Outcomes |
| :--- | :--- | :--- |
| **Stage 1** | **Toolchain, Project Anatomy & the Rendering Model** | `flutter doctor`, `flutter create`, `pubspec.yaml`, debug/profile/release modes (JIT vs AOT), hot reload vs hot restart, the Widget, Element and RenderObject trees, the frame pipeline from vsync to raster. You can read any Flutter project and explain what happens between `runApp` and the first pixel. |
| **Stage 2** | **Widgets, Layout & Composition** | `StatelessWidget`, `build` rules, composition, `BoxConstraints`, "constraints go down, sizes go up", `Row`/`Column`/`Expanded`/`Flexible`/`spacing`, `Stack`/`Positioned`, `ListView.builder`, slivers, `LayoutBuilder`, `MediaQuery.sizeOf`, callbacks, `ThemeData` and `ColorScheme.fromSeed`. You can build any static screen and fix overflow and unbounded-constraint errors. |
| **Stage 3** | **State & Reactivity** | `StatefulWidget` lifecycle, what `setState` does internally, `mounted`, keys (`ValueKey`, `ObjectKey`, `GlobalKey`), `InheritedWidget`/`InheritedNotifier`, `ChangeNotifier`, `ValueNotifier`, `ListenableBuilder`, controller disposal, immutable models with `copyWith`. You can choose where each piece of state lives and justify it. |
| **Stage 4** | **Navigation, Async & Dependency Injection** | `Navigator` and the Router API, `go_router` with deep links and redirects, `Future`/`Stream`, `FutureBuilder`, `StreamBuilder`, `async` gaps and `BuildContext`, Provider, Riverpod and Bloc compared. |
| **Stage 5** | **Forms, Networking, Persistence & Testing** | `Form`/`TextFormField` validation, `package:http`, JSON serialization, error states, local storage, unit, widget, golden and integration tests, mocking with fakes. |
| **Stage 6** | **Performance, Accessibility & Release** | DevTools, jank diagnosis, `const` and `RepaintBoundary`, Impeller, `Semantics`, text scaling, flavors and `--dart-define`, obfuscation, signing, store, desktop and web (`--wasm`) builds, CI/CD. |
| **Masterclasses** | **Rendering internals, custom RenderObjects, isolates, platform interop, flagship app** | Five deep dives that go below the widget layer and finish with an end-to-end production blueprint. |
| **Stage 7** | **Staff Interview Handbook** | 40+ interview Q&As across core concepts, internals, architecture and debugging scenarios, plus a one-page cheatsheet. |

---

## 🆕 Flutter Versions, What's New & Migration

Flutter ships a stable release roughly once a quarter. Each Flutter release bundles one Dart SDK release, so a Flutter upgrade is also a Dart language upgrade. The Dart language version your code is analysed with comes from the lower bound of `environment: sdk:` in `pubspec.yaml`, not from the installed SDK. That is why a new language feature only switches on after you raise the constraint.

### V.1 Release Timeline

```mermaid
timeline
    title Flutter releases that shape modern Flutter code
    section 3.10 (May 2023)
      Dart 3 : records, patterns, sealed classes, sound null safety only
      Impeller : default renderer on iOS
    section 3.16 (Nov 2023)
      Material 3 : useMaterial3 defaults to true
    section 3.22 (May 2024)
      WebAssembly : flutter build web --wasm reaches stable
    section 3.27 (Dec 2024)
      Impeller on Android : default on Vulkan-capable devices
      Layout : spacing parameter on Row, Column and Flex
    section 3.29 (Feb 2025)
      Dart 3.7 : new tall formatter style and wildcard variables
      Web : HTML renderer removed
    section 3.32 (May 2025)
      Dart 3.8 : null-aware collection elements
    section 3.35 (Aug 2025)
      Web : stateful hot reload on by default
    section 3.38 (Nov 2025)
      Dart 3.10 : dot shorthands
    section 3.44 (May 2026)
      Dart 3.12 : current stable that this repo's starter, tests and Docker build were verified on
```

### V.2 Compatibility Matrix

| Flutter | Dart | Released | Status | Headline change for app code |
| --- | --- | --- | --- | --- |
| 3.44 | 3.12 | May 2026 | Current stable; the starter's format check, analysis, 16 tests and web build were run on it | Everything in V.3 is available |
| 3.38 | 3.10 | Nov 2025 | Superseded; the starter's minimum (`sdk: ^3.10.0`) | Dot shorthands (`.center` instead of `MainAxisAlignment.center`) |
| 3.35 | 3.9 | Aug 2025 | Superseded | Stateful hot reload on web by default |
| 3.32 | 3.8 | May 2025 | Superseded | Null-aware elements `[?maybe]` |
| 3.29 | 3.7 | Feb 2025 | Superseded | Tall formatter style, `_` wildcards, HTML web renderer gone |
| 3.27 | 3.6 | Dec 2024 | Superseded | `Row`/`Column` `spacing`, `Color.withValues`, Impeller default on Android |
| 3.24 | 3.5 | Aug 2024 | Superseded | `PopScope.onPopInvokedWithResult` |
| 3.22 | 3.4 | May 2024 | Superseded | Wasm web builds stable, `WidgetState` replaces `MaterialState` |
| < 3.22 | < 3.4 | before 2024 | Unsupported | Upgrade before adopting anything in this guide |

The Flutter team supports only the latest stable release; fixes land in the next stable or a hotfix (`3.x.y`). There is no long-term-support line, so plan for one upgrade per quarter rather than a large jump once a year.

Tooling that moves with Flutter:

| Tool | What to keep current | How to check |
| --- | --- | --- |
| Android Gradle Plugin, Gradle, Kotlin | The versions `flutter create` writes for the current stable | `flutter analyze --suggestions` reports incompatible Java, Gradle and AGP combinations |
| Xcode and CocoaPods / Swift Package Manager | Recent Xcode for the current iOS SDK | `flutter doctor -v` |
| `flutter_lints` | Major version that matches your Dart SDK | `flutter pub outdated` |

### V.3 What's New in Current Stable (Flutter 3.44, Dart 3.12)

The features below arrived between Flutter 3.27 and 3.38 and are what most code written for older releases is missing. All of them are available on current stable. For the smaller additions in each later release, read that release's notes (linked in [Resources](#-resources)) before upgrading.

#### Dot shorthands (Dart 3.10)

When the expected type is known, you can drop the type name in front of an enum value, static member or constructor. Layout code gets shorter without losing type safety: the analyser still resolves `.center` against `MainAxisAlignment`.

```dart
// Before
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: const [Text('a'), Text('b')],
);

// After (requires `sdk: ^3.10.0` in pubspec.yaml)
Column(
  mainAxisAlignment: .center,
  crossAxisAlignment: .stretch,
  children: const [Text('a'), Text('b')],
);
```

The shorthand needs a context type. `final a = .center;` does not compile because there is nothing to resolve `.center` against.

#### Null-aware elements (Dart 3.8)

A `?` in front of a collection element inserts it only when it is non-null. It replaces the common `if (x != null) x` pattern in `children` lists.

```dart
Widget? subtitle = user.bio == null ? null : Text(user.bio!);

// Before
Column(children: [Text(user.name), if (subtitle != null) subtitle]);

// After
Column(children: [Text(user.name), ?subtitle]);
```

#### Wildcard variables and the tall formatter (Dart 3.7)

`_` is now a true wildcard: it declares nothing, so you can use it more than once in the same parameter list. The formatter also switched to a "tall" style that decides commas and line breaks for you; trailing commas are added or removed to fit the page width.

```dart
// Before: a second unused parameter had to be called __
itemBuilder: (_, __) => const Divider(),

// After
itemBuilder: (_, _) => const Divider(),
```

The new formatter style applies to packages whose language version is 3.7 or later. Expect a large one-time diff the first time you run `dart format .` after raising the SDK constraint, and commit it separately from behaviour changes.

#### `spacing` on `Row`, `Column` and `Flex` (Flutter 3.27)

```dart
// Before
Row(children: [a, const SizedBox(width: 12), b, const SizedBox(width: 12), c]);

// After
Row(spacing: 12, children: [a, b, c]);
```

The starter project's `MetricCard` and `HomePage` use `spacing`.

#### Wide-gamut `Color` API (Flutter 3.27)

`Color` now stores floating-point components with a colour space, so `withOpacity`, `.red`, `.green`, `.blue`, `.opacity` and `.value` are deprecated.

```dart
// Before (deprecated, and rounds alpha to 8 bits)
final overlay = Colors.black.withOpacity(0.4);
final argb = brand.value;

// After
final overlay = Colors.black.withValues(alpha: 0.4);
final argb = brand.toARGB32();
```

The original version of this repository's starter used `withOpacity`; the rewritten starter takes colours from the theme instead.

#### Web: no HTML renderer, Wasm as an option, hot reload by default

Since 3.29 a web build uses CanvasKit by default, and `flutter build web --wasm` adds a WebAssembly build (the skwasm renderer) that browsers with WasmGC load, falling back to CanvasKit elsewhere. The `--web-renderer` flag is gone. Since 3.35 `flutter run -d chrome` supports stateful hot reload without extra flags.

```bash
# Before (fails on current stable)
flutter build web --web-renderer html

# After
flutter build web            # CanvasKit, JavaScript
flutter build web --wasm     # skwasm + CanvasKit fallback
```

### V.4 Migration Guide (3.2x → 3.44)

Run the steps in order and commit after each one, so a regression can be bisected to a single step.

```bash
# 1. Upgrade the SDK and confirm the toolchain
flutter upgrade
flutter --version
flutter doctor -v

# 2. Raise the language version so new syntax and the new formatter apply.
#    Edit pubspec.yaml:   environment: sdk: ^3.10.0

# 3. Resolve dependencies, including new major versions
flutter pub upgrade --major-versions
flutter pub outdated

# 4. Apply the automated fixes the SDK ships for its own deprecations
dart fix --dry-run
dart fix --apply

# 5. Reformat once with the tall style, in its own commit
dart format .

# 6. Static analysis, tests, and builds for every platform you ship
flutter analyze
flutter test
flutter build web --wasm
flutter build apk --release
flutter build ipa --release        # on macOS

# 7. Native build tooling: let Flutter report incompatible Gradle/AGP/Java versions
flutter analyze --suggestions
```

`dart fix` rewrites most renamed APIs (`MaterialState` to `WidgetState`, `withOpacity` to `withValues`, `textScaleFactor` to `textScaler`). It cannot fix removed APIs with no direct replacement, such as `--web-renderer html` or `dart:html` code, which you port by hand to `package:web` and `dart:js_interop`.

### V.5 Deprecations & Breaking Changes

| Version | Deprecated / removed | Replacement | What breaks and how to fix it |
| --- | --- | --- | --- |
| 3.12 | `WillPopScope` | `PopScope` | `WillPopScope` blocks Android predictive back. Use `PopScope(canPop: false, onPopInvokedWithResult: ...)`. |
| 3.16 | `MediaQuery.textScaleFactor`, `Text.textScaleFactor` | `MediaQuery.textScalerOf`, `TextScaler` | Non-linear font scaling on Android 14 needs `TextScaler.scale(fontSize)`. `dart fix` handles most call sites. |
| 3.16 | Material 2 as the default | Material 3 (`useMaterial3: true` by default) | Colours, elevations and component shapes change. Set `useMaterial3: false` only as a temporary bridge. |
| 3.22 | `MaterialState`, `MaterialStateProperty` | `WidgetState`, `WidgetStateProperty` | Pure rename; `dart fix --apply`. |
| 3.22 | `ColorScheme.background`, `onBackground`, `surfaceVariant` | `surface`, `onSurface`, `surfaceContainerHighest` | Deprecated getters; switch to the surface-container roles. |
| 3.24 | `PopScope.onPopInvoked` | `onPopInvokedWithResult` | The callback now also receives the route's result. |
| 3.27 | `Color.withOpacity`, `.value`, `.red`/`.green`/`.blue`/`.opacity` | `withValues(alpha:)`, `toARGB32()`, `.r`/`.g`/`.b`/`.a` | New components are doubles in 0-1, not ints in 0-255. |
| 3.29 | HTML web renderer, `--web-renderer` flag | CanvasKit (default) or `--wasm` | Builds that pass the flag fail. Remove it; test text rendering and bundle size. |
| Dart 3.x | `dart:html`, `package:js` | `package:web`, `dart:js_interop` | Code using `dart:html` cannot compile to Wasm. Port interop before enabling `--wasm`. |
| 3.19+ | Imperative `apply from: flutter.gradle` in Android builds | Declarative `plugins { id "dev.flutter.flutter-gradle-plugin" }` | Old Android folders fail on new AGP. Regenerate with `flutter create .` in a branch and diff. |

---

## 📋 Table of Contents

- [🆕 Versions, What's New & Migration](#-flutter-versions-whats-new--migration)
- [1. Stage 1: Toolchain, Project Anatomy & the Rendering Model](#1-stage-1-toolchain-project-anatomy--the-rendering-model)
  - [1.1 What Flutter Is and the Problem It Solves](#11-what-flutter-is-and-the-problem-it-solves)
  - [1.2 Installing the SDK and Running Your First App](#12-installing-the-sdk-and-running-your-first-app)
  - [1.3 Project Anatomy](#13-project-anatomy)
  - [1.4 Dart Essentials for Flutter Developers](#14-dart-essentials-for-flutter-developers)
  - [1.5 Build Modes: Debug, Profile and Release](#15-build-modes-debug-profile-and-release)
  - [1.6 The Three Trees: Widget, Element and RenderObject](#16-the-three-trees-widget-element-and-renderobject)
  - [1.7 The Frame Pipeline: from `setState` to Pixels](#17-the-frame-pipeline-from-setstate-to-pixels)
  - [1.8 Line-by-Line Walkthrough of the Starter Project](#18-line-by-line-walkthrough-of-the-starter-project)
  - [1.9 Hot Reload, Hot Restart and Full Restart](#19-hot-reload-hot-restart-and-full-restart)
  - [1.10 Pitfalls](#110-pitfalls)
  - [1.11 Best Practices](#111-best-practices)
  - [1.12 Hands-on Exercise](#112-hands-on-exercise)
- [2. Stage 2: Widgets, Layout & Composition](#2-stage-2-widgets-layout--composition)
  - [2.1 `StatelessWidget` and the Rules of `build`](#21-statelesswidget-and-the-rules-of-build)
  - [2.2 Composition over Inheritance](#22-composition-over-inheritance)
  - [2.3 The Layout Protocol: Constraints Go Down, Sizes Go Up, Parent Sets Position](#23-the-layout-protocol-constraints-go-down-sizes-go-up-parent-sets-position)
  - [2.4 Flex Layout: `Row`, `Column`, `Expanded`, `Flexible` and `spacing`](#24-flex-layout-row-column-expanded-flexible-and-spacing)
  - [2.5 Layering with `Stack`, `Positioned` and `Align`](#25-layering-with-stack-positioned-and-align)
  - [2.6 Scrolling: `ListView.builder`, Slivers and Lazy Building](#26-scrolling-listviewbuilder-slivers-and-lazy-building)
  - [2.7 Responsive and Adaptive Layout](#27-responsive-and-adaptive-layout)
  - [2.8 Data Down, Events Up: Constructor Parameters and Callbacks](#28-data-down-events-up-constructor-parameters-and-callbacks)
  - [2.9 Material 3 Theming](#29-material-3-theming)
  - [2.10 Pitfalls](#210-pitfalls)
  - [2.11 Best Practices](#211-best-practices)
  - [2.12 Hands-on Exercise](#212-hands-on-exercise)
- [3. Stage 3: State & Reactivity](#3-stage-3-state--reactivity)
  - [3.1 Ephemeral State vs App State](#31-ephemeral-state-vs-app-state)
  - [3.2 `StatefulWidget` and the `State` Lifecycle](#32-statefulwidget-and-the-state-lifecycle)
  - [3.3 What `setState` Actually Does](#33-what-setstate-actually-does)
  - [3.4 Keys and Element Identity](#34-keys-and-element-identity)
  - [3.5 `InheritedWidget` and `BuildContext` Lookups](#35-inheritedwidget-and-buildcontext-lookups)
  - [3.6 Listenables: `ChangeNotifier`, `ValueNotifier` and Their Builders](#36-listenables-changenotifier-valuenotifier-and-their-builders)
  - [3.7 Controllers, Ownership and Disposal](#37-controllers-ownership-and-disposal)
  - [3.8 Immutable Models and Equality](#38-immutable-models-and-equality)
  - [3.9 Choosing a State Management Approach](#39-choosing-a-state-management-approach)
  - [3.10 Pitfalls](#310-pitfalls)
  - [3.11 Best Practices](#311-best-practices)
  - [3.12 Hands-on Exercise](#312-hands-on-exercise)
- [4. Stage 4: Navigation, Async & Dependency Injection](#4-stage-4-navigation-async--dependency-injection)
- [5. Stage 5: Forms, Networking, Persistence & Testing](#5-stage-5-forms-networking-persistence--testing)
- [6. Stage 6: Performance, Accessibility & Release](#6-stage-6-performance-accessibility--release)
- [M1. Masterclass: The Rendering Pipeline and Impeller](#m1-masterclass-the-rendering-pipeline-and-impeller)
- [M2. Masterclass: Custom RenderObjects and CustomPainter](#m2-masterclass-custom-renderobjects-and-custompainter)
- [M3. Masterclass: Isolates and Concurrency](#m3-masterclass-isolates-and-concurrency)
- [M4. Masterclass: Platform Interop with Channels, Pigeon and FFI](#m4-masterclass-platform-interop-with-channels-pigeon-and-ffi)
- [M5. Masterclass: Flagship Blueprint, a Production Flutter App End to End](#m5-masterclass-flagship-blueprint-a-production-flutter-app-end-to-end)
- [7. Stage 7: Staff Flutter Engineer Interview Handbook & Cheatsheet](#7-stage-7-staff-flutter-engineer-interview-handbook--cheatsheet)
  - [7.1 Core Concepts (Q1-Q10)](#71-core-concepts-q1-q10)
  - [7.2 Internals & Performance (Q11-Q20)](#72-internals--performance-q11-q20)
  - [7.3 Architecture & Design (Q21-Q30)](#73-architecture--design-q21-q30)
  - [7.4 Scenario & Debugging Questions (Q31-Q40)](#74-scenario--debugging-questions-q31-q40)
  - [7.5 Staff Cheatsheet](#75-staff-cheatsheet)
- [🧪 Example Projects](#-example-projects)
- [📝 Cheat Sheets](#-cheat-sheets)
- [📚 Resources](#-resources)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)
- [🙏 Acknowledgments](#-acknowledgments)
- [🌐 Connect with me](#-connect-with-me)
- [☕ Support](#-support)

---

## 1. Stage 1: Toolchain, Project Anatomy & the Rendering Model

This stage installs the SDK, walks through every file in the starter project, and builds the mental model the rest of the guide depends on: Flutter draws every pixel itself, widgets are cheap descriptions, and three parallel trees turn those descriptions into pixels once per frame. You need basic programming experience; no Dart is assumed. At the end you can create, run and hot-reload an app on any platform and explain what happens between `runApp` and the first frame.

```mermaid
flowchart TD
    SRC["Your Dart code: lib/*.dart"] --> CLI["flutter tool"]
    CLI -->|"debug"| JIT["Dart VM, JIT + hot reload"]
    CLI -->|"profile / release"| AOT["AOT native code (ARM, x64)"]
    CLI -->|"web"| WEB["dart2js or dart2wasm"]
    JIT --> FW["Framework: widgets, rendering, gestures"]
    AOT --> FW
    WEB --> FW
    FW --> ENG["Engine (C++): Impeller or Skia, text, Dart runtime"]
    ENG --> EMB["Embedder: Android, iOS, macOS, Windows, Linux, browser"]
    EMB --> GPU["GPU / screen"]
```

### 1.1 What Flutter Is and the Problem It Solves

Flutter is a UI toolkit that compiles one Dart codebase for Android, iOS, web, Windows, macOS and Linux. The key design decision is that **Flutter does not wrap the platform's native widgets**. It ships its own rendering engine and paints every button, text run and shadow onto a surface the platform hands it. The platform supplies a window, input events, accessibility bridges and access to services; Flutter supplies everything you see.

That choice has direct consequences:

- **Pixel consistency.** A screen looks the same on a five-year-old Android phone and on the newest iPhone, because the same code paints it.
- **No bridge in the hot path.** Layout and painting happen in Dart and C++ inside one process. There is no per-frame serialisation between a JavaScript thread and native views.
- **You own platform fidelity.** If iOS changes how a switch looks, Flutter's Cupertino widgets have to be updated to match. Native feel is a library concern, not free.
- **Bigger binaries.** The engine and framework add a few megabytes to every app.

The layers, from bottom to top:

| Layer | Written in | Responsibility |
| --- | --- | --- |
| Embedder | Kotlin/Java, Swift/Objective-C, C++ | Creates the window or surface, runs the event loop, forwards input, lifecycle and accessibility. |
| Engine | C++ | Dart runtime, Impeller (or Skia) rasterizer, text layout, platform channels. |
| Framework, `dart:ui` | Dart | Lowest-level Dart API: `Canvas`, `Picture`, `Scene`, pointer packets. |
| Framework, rendering | Dart | `RenderObject` tree: layout, painting, hit testing. |
| Framework, widgets | Dart | `Widget`, `Element`, `State`, `BuildContext`, `InheritedWidget`. |
| Material and Cupertino | Dart | Design-system components built from the widgets layer. |

Every layer above the engine is ordinary Dart you can read. Command-click `ElevatedButton` in your editor and you will land in source you can step through with the debugger.

How Flutter compares with the main alternatives:

| Concern | Flutter | React Native | Native (Jetpack Compose, SwiftUI) | Compose Multiplatform |
| --- | --- | --- | --- | --- |
| Language | Dart | TypeScript/JavaScript | Kotlin, Swift | Kotlin |
| Rendering | Own engine draws everything | Platform native views via the Fabric renderer | Platform toolkit | Skia-based, own rendering (Android uses native Compose) |
| Code sharing | UI and logic | UI and logic | None across platforms | UI and logic |
| Native look | Re-implemented (Material, Cupertino) | Real native controls | Real native controls | Re-implemented |
| Hot reload | Stateful, sub-second | Fast Refresh | Previews, limited live edit | Hot reload on desktop |
| Web target | Canvas or Wasm rendering | React Native Web (DOM) | No | Wasm (Beta since 2025) |

Choose Flutter when you want one team to ship a custom-designed UI to several platforms with consistent behaviour. Choose native when the app is a thin layer over platform features (widgets on the home screen, deep OS integration) or must adopt every new platform control on day one.

### 1.2 Installing the SDK and Running Your First App

Flutter is one SDK that contains the Dart SDK, the `flutter` command-line tool, the engine binaries for each platform and the framework source. Install it through the official installer for your OS (or the VS Code Flutter extension, which downloads it for you), then verify the toolchain.

```bash
# Confirm the SDK is on PATH and see which channel and versions you have
flutter --version

# Diagnose every platform toolchain: Android SDK, Xcode, Chrome, Visual Studio
flutter doctor -v

# Accept Android SDK licences once (needed before the first Android build)
flutter doctor --android-licenses

# See every device and simulator Flutter can target right now
flutter devices
```

Release channels:

| Channel | Use it for | Update cadence |
| --- | --- | --- |
| `stable` | Production apps and this guide | About once a quarter, plus hotfixes |
| `beta` | Trying the next stable a few weeks early | Monthly |
| `main` | Contributing to Flutter itself | Every commit |

```bash
flutter channel stable
flutter upgrade
```

Pin the SDK per project when several apps on one machine need different versions. The community tool FVM is common for that; in CI, the `subosito/flutter-action` step used in this repo's `ci.yml` installs the version you request.

Create and run an app:

```bash
# Generate a project for the platforms you care about
flutter create --org dev.example --platforms android,ios,web my_app
cd my_app

# Run on a specific device; -d chrome, -d macos, -d emulator-5554 ...
flutter run -d chrome

# While it runs, the terminal accepts single-key commands:
#   r  hot reload        R  hot restart       q  quit
#   p  toggle debug paint (layout bounds)     o  switch target platform look
#   v  open DevTools in the browser
```

To add a platform to an existing project later, run `flutter create --platforms windows .` in the project root. It generates the missing folder and leaves your `lib/` untouched. The starter in this repository ships only the `web/` folder so the repo stays small; add `android`, `ios` or a desktop target the same way.

### 1.3 Project Anatomy

The starter project at the root of this repository:

```text
learn-flutter/
├── pubspec.yaml               package name, SDK constraint, dependencies, assets
├── pubspec.lock               exact resolved versions (committed for apps)
├── analysis_options.yaml      lint rules used by `flutter analyze` and your IDE
├── lib/
│   ├── main.dart              entry point: runApp(...)
│   ├── app.dart               MaterialApp, theme, owns the shared controller
│   ├── data/curriculum.dart   const seed data
│   ├── models/roadmap_stage.dart   immutable model with copyWith and ==
│   ├── state/progress_controller.dart   ChangeNotifier holding shared state
│   ├── state/progress_scope.dart        InheritedNotifier that exposes it
│   ├── screens/home_page.dart          the screen
│   └── widgets/                         small reusable widgets
├── test/                      unit and widget tests, run by `flutter test`
├── web/                       index.html, manifest, icons for the web target
├── Dockerfile, docker/nginx.conf   production web image
└── .github/workflows/ci.yml   format, analyze, test, build, Docker smoke test
```

`pubspec.yaml` is the package manifest. Every field matters:

```yaml
name: learn_flutter            # package name; imports use package:learn_flutter/...
description: Starter app for the Learn Flutter guide.
publish_to: none               # an app, never published to pub.dev
version: 1.0.0+1               # versionName+versionCode (Android) / CFBundleShortVersionString+CFBundleVersion (iOS)

environment:
  sdk: ^3.10.0                 # lower bound = language version the code is analysed with

dependencies:
  flutter:
    sdk: flutter               # the framework comes from the SDK, not from pub.dev

dev_dependencies:
  flutter_test:
    sdk: flutter               # test runner and WidgetTester
  flutter_lints: ^6.0.0        # recommended lint set

flutter:
  uses-material-design: true   # bundles the Material Icons font
```

| Field | What it controls | Common mistake |
| --- | --- | --- |
| `name` | The import prefix `package:<name>/` and the Dart package identity | Renaming it without updating imports breaks every `package:` import. |
| `version` | Store version and build number, split at `+` | Forgetting to bump the build number; stores reject a duplicate. |
| `environment.sdk` | Minimum SDK and the language version | Leaving it at an old lower bound disables new syntax such as dot shorthands. |
| `dependencies` | Packages your shipped code imports | Putting test-only packages here, which ships them in the app. |
| `dev_dependencies` | Tooling, tests, code generators | Importing a dev dependency from `lib/`: works locally, then fails for consumers. |
| `flutter.assets` | Files bundled into the app | Listing a folder without the trailing `/`, which bundles nothing. |

Lockfile rule: **apps commit `pubspec.lock`; reusable packages do not.** An app needs reproducible builds. A package must work with whatever compatible versions its users resolve. CI here runs `flutter pub get --enforce-lockfile`, which fails if the lockfile does not satisfy `pubspec.yaml` instead of silently changing it.

Dependency commands you use weekly:

```bash
flutter pub add go_router              # add to dependencies
flutter pub add --dev mocktail         # add to dev_dependencies
flutter pub get                        # resolve and download
flutter pub outdated                   # what can be upgraded and what blocks it
flutter pub upgrade --major-versions   # rewrite constraints to the newest majors
flutter pub deps --style=compact       # print the resolved graph
```

### 1.4 Dart Essentials for Flutter Developers

Flutter code uses a small part of Dart heavily. These are the features you will read on every screen.

```dart
// Sound null safety: a type without ? can never hold null.
String title = 'Learn';          // never null
String? subtitle;                // may be null, starts as null

// final = assigned once at runtime; const = known at compile time and deeply immutable.
final startedAt = DateTime.now();
const padding = EdgeInsets.all(16);

// Named parameters, `required`, and default values are how widgets take arguments.
class Badge {
  const Badge({required this.label, this.count = 0});
  final String label;
  final int count;
}

// Null-aware operators
int length(String? s) => s?.length ?? 0;

// Records: lightweight, immutable, structurally typed tuples
(int done, int total) progress() => (3, 7);

// Patterns and switch expressions
String describe(Object value) => switch (value) {
  int n when n < 0 => 'negative',
  int n => 'int $n',
  String s => 'text of ${s.length}',
  (int a, int b) => 'pair $a,$b',
  _ => 'something else',
};

// Sealed classes: the compiler checks that a switch covers every subtype.
sealed class LoadState {}
class Loading extends LoadState {}
class Loaded extends LoadState {
  Loaded(this.items);
  final List<String> items;
}
class Failed extends LoadState {
  Failed(this.message);
  final String message;
}

String render(LoadState state) => switch (state) {
  Loading() => 'spinner',
  Loaded(:final items) => '${items.length} items',
  Failed(:final message) => 'error: $message',
};

void main() {
  final (done, total) = progress();
  print('$done/$total ${describe(-1)} ${render(Loaded(['a']))}');
  print(length(subtitle) + const Badge(label: 'x').count + title.length);
  print(startedAt.isBefore(DateTime.now()) || padding.left == 16);
}
```

Save it as `bin/tour.dart` in any Dart package (or paste it into DartPad) and run `dart run bin/tour.dart`.

| Feature | Why Flutter code depends on it |
| --- | --- |
| `const` constructors | Identical `const` widgets are canonicalised; the framework can skip rebuilding a subtree whose widget instance did not change. |
| Named, `required` parameters | Widget constructors read like configuration: `Padding(padding: ..., child: ...)`. |
| `final` fields | Widgets are immutable. Every field of a widget class should be `final`; the `@immutable` annotation on `Widget` makes the analyser warn otherwise. |
| Null safety | `BuildContext` lookups such as `Theme.of` return non-null; `maybeOf` variants return nullable types and force you to handle absence. |
| Sealed classes + `switch` | Exhaustive UI states: the compiler tells you when a new state is not rendered. |
| `async` / `await` | Every I/O call; covered in Stage 4. |

### 1.5 Build Modes: Debug, Profile and Release

The same source compiles three different ways. Choosing the wrong mode is the most common reason for "Flutter is slow" reports.

```mermaid
flowchart LR
    D["flutter run (debug)"] --> DJ["Dart VM with JIT, asserts on, service protocol on"]
    P["flutter run --profile"] --> PA["AOT code, asserts off, DevTools timeline on"]
    R["flutter run --release / flutter build"] --> RA["AOT code, asserts off, no debugging, tree-shaken"]
    DJ --> HR["Hot reload, breakpoints, slower frames"]
    PA --> PM["Realistic performance numbers"]
    RA --> ST["What users run"]
```

| | Debug | Profile | Release |
| --- | --- | --- | --- |
| Compilation (mobile, desktop) | JIT in the Dart VM | AOT | AOT |
| Hot reload | Yes | No | No |
| `assert()` | Evaluated | Removed | Removed |
| DevTools | Everything | Performance and memory views | None |
| Where it runs | Devices, emulators, simulators | Physical devices (not the iOS Simulator) | Physical devices (not the iOS Simulator) |
| Use it for | Writing code | Measuring frame times and memory | Shipping and store builds |
| `kDebugMode` / `kProfileMode` / `kReleaseMode` | `true` / `false` / `false` | `false` / `true` / `false` | `false` / `false` / `true` |

Debug frames are slow on purpose: JIT code is not optimised and the framework runs extra checks. **Never judge performance in debug mode.** Measure with `flutter run --profile` on a real, preferably low-end, device.

```dart
import 'package:flutter/foundation.dart';

void logVerbose(String message) {
  // kDebugMode is a compile-time constant: in release builds the whole
  // branch, including the string building, is removed by the compiler.
  if (kDebugMode) {
    debugPrint(message);
  }
}
```

On the web, debug builds use the development compiler (DDC) and release builds use `dart2js` or, with `--wasm`, `dart2wasm`.

### 1.6 The Three Trees: Widget, Element and RenderObject

A `Widget` is an immutable **description** of part of the UI: "a padding of 16 around a text that says Hello". It is a short-lived configuration object, and you create new ones on every build. The framework keeps two longer-lived trees behind it:

- **Element tree.** One `Element` per widget position. Elements are the instances that live across frames. They hold the reference to the current widget, the `State` for stateful widgets, the parent/child links and the dependency list for `InheritedWidget`s. `BuildContext` is the `Element` itself, typed as an interface.
- **RenderObject tree.** Only widgets that actually lay out or paint (`Padding`, `Text`, `Row`) create a `RenderObject`. Render objects do layout, painting and hit testing, and they are expensive to create, so they are mutated in place rather than rebuilt.

```mermaid
flowchart LR
    subgraph W["Widgets: rebuilt freely"]
        W1["MaterialApp"] --> W2["HomePage"]
        W2 --> W3["Padding"]
        W3 --> W4["Text 'Hello'"]
    end
    subgraph E["Elements: long-lived"]
        E1["StatefulElement"] --> E2["StatelessElement"]
        E2 --> E3["RenderObjectElement"]
        E3 --> E4["RenderObjectElement"]
    end
    subgraph R["RenderObjects: layout and paint"]
        R3["RenderPadding"] --> R4["RenderParagraph"]
    end
    W1 -.-> E1
    W2 -.-> E2
    W3 -.-> E3
    W4 -.-> E4
    E3 -.-> R3
    E4 -.-> R4
```

When a parent rebuilds and returns a new child widget, the element in that slot calls `Widget.canUpdate(oldWidget, newWidget)`:

```dart
// Simplified from the framework: two widgets match when they have the same
// runtime type and the same key.
static bool canUpdate(Widget oldWidget, Widget newWidget) {
  return oldWidget.runtimeType == newWidget.runtimeType &&
      oldWidget.key == newWidget.key;
}
```

- **Match:** the element keeps itself, its `State` and its `RenderObject`, and just swaps in the new widget. A `RenderPadding` gets its `padding` property updated; nothing is re-created.
- **No match:** the old element and its whole subtree are unmounted (state is disposed), and a new element is inflated from the new widget.

This single rule explains most "why did my state reset?" bugs (the type or key changed at that position) and "why did my state stick to the wrong item?" bugs (the type and key matched when they should not have). Keys are covered in [3.4](#34-keys-and-element-identity).

| Tree | Created by | Lifetime | Cost to create | You touch it through |
| --- | --- | --- | --- | --- |
| Widget | Your `build` methods | One build | Very cheap (a small Dart object) | Constructors |
| Element | The framework, when a widget is inflated | Until the position is removed or no longer matches | Moderate | `BuildContext` |
| RenderObject | `RenderObjectWidget.createRenderObject` | Same as its element | Expensive (layout and paint state) | Custom render objects (Masterclass M2) |

### 1.7 The Frame Pipeline: from `setState` to Pixels

Flutter produces frames on demand. Nothing is drawn unless something asked for a frame: a `setState`, an animation tick, a scroll, a resize.

```mermaid
sequenceDiagram
    participant App as Your code
    participant Owner as BuildOwner / PipelineOwner
    participant UI as UI thread (Dart)
    participant Raster as Raster thread (Impeller)
    participant GPU as GPU
    App->>Owner: setState() marks element dirty
    Owner->>UI: scheduleFrame()
    Note over UI: waits for vsync
    UI->>UI: animate: run Ticker callbacks
    UI->>UI: build: rebuild dirty elements
    UI->>UI: layout: dirty RenderObjects
    UI->>UI: paint: record display lists into layers
    UI->>UI: semantics: update accessibility tree
    UI->>Raster: submit layer tree (Scene)
    Raster->>GPU: encode and submit draw commands
    GPU-->>Raster: frame presented
```

| Phase | Work done | Typical cause of jank |
| --- | --- | --- |
| Animate | `Ticker` callbacks update animation values | Expensive work in an animation listener |
| Build | Dirty elements call `build` | Rebuilding a large subtree for a tiny change; heavy work inside `build` |
| Layout | Render objects compute sizes and positions | Intrinsic measurements (`IntrinsicHeight`) in long lists; deep nesting |
| Paint | Render objects record drawing commands | Painting a large area that did not change (missing `RepaintBoundary`) |
| Composite and raster | The engine turns layers into GPU commands | `saveLayer` from `Opacity`, `ShaderMask`, clips with anti-aliasing; first-time shader setup on old Skia builds |

At 60 Hz each frame has about 16.7 ms; at 120 Hz about 8.3 ms. The UI thread and the raster thread work in parallel on consecutive frames, so each has the full budget. DevTools shows both bars per frame; Stage 6 teaches how to read them.

Since Flutter 3.29, on Android and iOS, the Dart UI code runs on the platform's main thread rather than a separate UI thread. This makes synchronous calls into platform code possible for interop, but it also means a long synchronous Dart computation blocks platform event handling too. Move heavy work to an isolate (Masterclass M3).

### 1.8 Line-by-Line Walkthrough of the Starter Project

`lib/main.dart`:

```dart
import 'package:flutter/widgets.dart';
import 'package:learn_flutter/app.dart';

/// Entry point. `runApp` attaches the root widget to the view the engine
/// provides and schedules the first frame.
void main() {
  runApp(const LearnFlutterApp());
}
```

| Line / API | Role | What happens at runtime |
| --- | --- | --- |
| `import 'package:flutter/widgets.dart'` | Brings in `runApp` without Material | `main.dart` needs only the widgets layer; Material is imported where it is used. |
| `void main()` | Dart entry point | Called by the engine after the isolate starts. |
| `runApp(...)` | Bootstraps the framework | Creates `WidgetsFlutterBinding` if needed, inflates the root widget into the element tree, schedules the first frame. |
| `const LearnFlutterApp()` | Root widget | `const` because it has no runtime arguments. |

`lib/app.dart`, the root:

```dart
class LearnFlutterApp extends StatefulWidget {
  const LearnFlutterApp({super.key, this.initialStages = curriculum});

  final List<RoadmapStage> initialStages;

  @override
  State<LearnFlutterApp> createState() => _LearnFlutterAppState();
}

class _LearnFlutterAppState extends State<LearnFlutterApp> {
  late final ProgressController _progress = ProgressController(
    widget.initialStages,
  );

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF02569B);
    return ProgressScope(
      controller: _progress,
      child: MaterialApp(
        title: 'Learn Flutter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: seed),
        darkTheme: ThemeData(
          colorSchemeSeed: seed,
          brightness: Brightness.dark,
        ),
        home: const HomePage(),
      ),
    );
  }
}
```

| Line / API | Role | What happens at runtime |
| --- | --- | --- |
| `StatefulWidget` | The root owns a long-lived object | Its `State` survives rebuilds, so the controller is created once. |
| `this.initialStages = curriculum` | Injectable seed data | Tests pass a four-stage list; the app uses the `const` curriculum. |
| `late final ... = ProgressController(...)` | Lazy field initialiser | Runs on first access, which is the first `build`. `widget` is available by then. |
| `dispose()` | Lifecycle hook | Called when the element is removed for good; releases the controller's listeners. |
| `ProgressScope(controller: ...)` | `InheritedNotifier` above `MaterialApp` | Every route below can call `ProgressScope.of(context)`. |
| `ThemeData(colorSchemeSeed: seed)` | Material 3 theme | Generates a full tonal `ColorScheme` from one colour. |
| `darkTheme:` | Second theme | `MaterialApp` picks it when the OS is in dark mode (`themeMode` defaults to `system`). |
| `home: const HomePage()` | First route | `MaterialApp` creates a `Navigator` with this page as its only route. |

Why is the controller above `MaterialApp` rather than inside `HomePage`? Because every route pushed later (Stage 4) is a sibling of `HomePage` under the `Navigator`, not a child of it. State that several routes share must live above the `Navigator`.

### 1.9 Hot Reload, Hot Restart and Full Restart

Hot reload is the reason Flutter development feels fast, and its limits are the reason it sometimes "does nothing".

```mermaid
flowchart TD
    E["You save a .dart file"] --> C["flutter tool compiles changed libraries to a kernel delta"]
    C --> V["Dart VM loads new code into the running isolate"]
    V --> RA["Framework calls reassemble() on the root"]
    RA --> RB["Every element rebuilds with the new build methods"]
    RB --> KEEP["State objects, field values and navigation stack are kept"]
```

| Action | Key | Keeps `State` | Re-runs `main()` and `initState` | Use when |
| --- | --- | --- | --- | --- |
| Hot reload | `r` | Yes | No | Changing `build` methods, styles, layout, most logic |
| Hot restart | `R` | No | Yes | Changing `initState`, global or static initialisers, enum definitions, generic type parameters |
| Full restart | `q` then `flutter run` | No | Yes | Changing native code, `pubspec.yaml` assets or plugins, `AndroidManifest.xml`, `Info.plist` |

Changes that hot reload cannot apply, with the symptom you see:

- **Field initialisers and `initState`.** The `State` object already exists, so `int _count = 10;` changed to `20` keeps showing the old value until a hot restart.
- **`main()` and global variables.** They already ran.
- **Changing a `StatelessWidget` to a `StatefulWidget` (or back).** The tool reports that the change requires a restart.
- **Native code and new plugins.** The compiled host app does not change; you get `MissingPluginException` until a full rebuild.

### 1.10 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Measuring performance in debug mode | Janky scrolling, "Flutter is slow", red frames in the performance overlay | Profile with `flutter run --profile` on a physical device. |
| Old `sdk:` lower bound in `pubspec.yaml` | `This requires the 'dot-shorthands' language feature to be enabled.` | Raise `environment: sdk:` to `^3.10.0` and run `flutter pub get`. |
| Editing `initState` and pressing `r` | The change has no visible effect | Press `R` (hot restart). |
| Adding a plugin and hot reloading | `MissingPluginException(No implementation found for method ... on channel ...)` | Stop the app and run `flutter run` again so native code is rebuilt. |
| Android licences not accepted | `flutter doctor` shows `Android license status unknown`; Gradle fails | `flutter doctor --android-licenses`. |
| Not committing `pubspec.lock` in an app | CI builds a different dependency set than your machine | Commit the lockfile; use `flutter pub get --enforce-lockfile` in CI. |
| Running `flutter pub get` in a subfolder | `Expected to find project root in current working directory.` | Run commands from the folder that holds `pubspec.yaml`. |
| Using `print` in production code | Lint `avoid_print`; logs truncated on Android | Use `debugPrint` for development logs and a logging package for production. |
| Expecting a widget to "be" the UI element | Trying to read size or position from a widget object | Widgets are configuration; size lives on the `RenderObject`. Use `LayoutBuilder` or a `GlobalKey` (Stage 3). |

### 1.11 Best Practices

- **Stay on the stable channel:** it is the only channel with a support promise and the one package authors test against.
- **Run `flutter doctor -v` after every upgrade:** it catches toolchain drift (Xcode, Android SDK) before a confusing build error does.
- **Commit `pubspec.lock` for apps:** builds become reproducible across laptops and CI.
- **Turn on `flutter_lints` and keep the analyser clean:** most lints point at real bugs, such as missing `const` or a `BuildContext` used across an `await`.
- **Use package imports (`package:learn_flutter/...`) consistently:** mixing relative and package imports of the same file can load it twice, with two copies of every static field.
- **Profile on the slowest device you support:** emulators and new phones hide jank.
- **Learn the terminal keys of `flutter run`:** `r`, `R`, `p` and `v` save more time than any IDE plugin.

### 1.12 Hands-on Exercise

1. Clone this repository and run `flutter pub get`, then `flutter test`. Expected output ends with `All tests passed!`.
2. Run the app with `flutter run -d chrome`. Press `p` to show layout bounds and find the `Padding` around each `Card`.
3. Change the seed colour in `lib/app.dart` from `0xFF02569B` to `0xFF6750A4` and press `r`. The whole theme regenerates without losing the counter value.
4. Change `late int _count = widget.initial;` in `lib/widgets/counter_panel.dart` to `late int _count = widget.initial + 10;`, press `r` and observe that nothing changes; press `R` and observe the new value. Write down why (answer in [1.9](#19-hot-reload-hot-restart-and-full-restart)).
5. Run `flutter run --profile -d chrome` (or on a device) and open DevTools with `v`. Find the frame chart.

The starter project itself is the reference solution; the explanation for step 4 is in section 1.9.

[Back to top ⤴️](#-table-of-contents)

---

## 2. Stage 2: Widgets, Layout & Composition

Stage 2 covers how screens are put together: small immutable widgets composed into trees, and the one layout rule every widget obeys. Prerequisite: Stage 1's three trees. Afterwards you can build any static or responsive screen, read a "RenderFlex overflowed" or "unbounded height" error and know the fix before you finish reading it, and theme an app with Material 3.

```mermaid
flowchart TD
    P["Parent RenderObject"] -->|"1. passes BoxConstraints (min/max width and height)"| C["Child RenderObject"]
    C -->|"2. lays out its own children"| G["Grandchildren"]
    G -->|"3. return their sizes"| C
    C -->|"4. picks its Size within the constraints"| P
    P -->|"5. sets the child's offset (position)"| C
```

### 2.1 `StatelessWidget` and the Rules of `build`

A `StatelessWidget` is a function from configuration (its `final` fields) and inherited data (theme, media query) to a widget subtree. The framework calls `build` whenever it needs the description: when the widget is first inserted, when its parent rebuilds with a new instance, and when an `InheritedWidget` it depends on changes.

```dart
import 'package:flutter/material.dart';

class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.name, this.emphasised = false});

  final String name;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineSmall;
    return Text(
      'Hello, $name',
      style: emphasised ? style?.copyWith(fontWeight: FontWeight.bold) : style,
    );
  }
}

void main() => runApp(
  const MaterialApp(
    home: Scaffold(body: Center(child: Greeting(name: 'Ada', emphasised: true))),
  ),
);
```

`build` has rules that follow from "it may run every frame":

| Rule | Why |
| --- | --- |
| No side effects (no network calls, no writes, no `setState`) | `build` can run many times per second, in any order relative to siblings, and sometimes speculatively. |
| No expensive computation | It runs inside the 16 ms frame budget. Pre-compute in `initState`, in a controller, or in an isolate. |
| Return a new tree every time | Do not cache widget instances in mutable fields; keep them `final` or `const`. |
| Read inherited data through `context` | `Theme.of(context)` registers a dependency, so the widget rebuilds when the theme changes. |

The starter's `MetricCard` (`lib/widgets/metric_card.dart`) follows all four: it reads the theme, formats nothing heavy and returns a fresh `Card`.

### 2.2 Composition over Inheritance

Flutter has no `Button` base class you subclass to make a red button. You build a new widget whose `build` returns the existing pieces configured the way you want. Even framework widgets are compositions: `ElevatedButton` is built from `Material`, `InkWell`, `Padding`, `Align` and `DefaultTextStyle`.

```dart
import 'package:flutter/material.dart';

/// A labelled value, composed from four framework widgets.
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: text.labelMedium),
            Text(value, style: text.headlineMedium),
          ],
        ),
      ),
    );
  }
}
```

Extracting a widget class versus a helper method that returns a widget:

```dart
// Helper method: part of the parent's build. It rebuilds whenever the parent
// does, gets the parent's context, and cannot be const.
Widget _buildHeader(BuildContext context) => const Text('Header');

// Widget class: its own Element. It can be const, has its own BuildContext,
// and the framework can skip it when its configuration is unchanged.
class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) => const Text('Header');
}
```

| | Helper method | Widget class |
| --- | --- | --- |
| Own `Element` and `BuildContext` | No (uses the caller's) | Yes |
| Can be `const` and skipped on rebuild | No | Yes |
| Shows up in DevTools' widget inspector | No | Yes |
| Can be tested alone with `pumpWidget` | Only through the parent | Yes |
| Boilerplate | Lowest | A class and constructor |

Prefer widget classes for anything reused or anything with more than a few lines. A helper method is acceptable for a tiny private fragment that only exists to keep one `build` readable.

### 2.3 The Layout Protocol: Constraints Go Down, Sizes Go Up, Parent Sets Position

Every box layout in Flutter is a single pass down and up the render tree:

1. A parent gives each child a `BoxConstraints`: a minimum and maximum width and height.
2. The child chooses a `Size` that satisfies those constraints, after laying out its own children the same way.
3. The parent decides where to place the child (its offset). The child does not know its position.

```dart
// What BoxConstraints carries
const tight = BoxConstraints.tightFor(width: 100, height: 50); // min == max
const loose = BoxConstraints(maxWidth: 300, maxHeight: 600);  // min 0
const unboundedHeight = BoxConstraints(maxWidth: 300);         // maxHeight = infinity
```

| Constraint kind | Meaning | Who produces it |
| --- | --- | --- |
| Tight (`min == max`) | The child has no choice of size | The screen for the root, `SizedBox`, `Expanded` along the main axis |
| Loose (`min == 0`) | The child may be any size up to the maximum | `Center`, `Align`, `Scaffold` body (after the app bar) |
| Unbounded (`max == infinity`) | The child may be as large as it wants on that axis | `Row` (width) and `Column` (height) for non-flex children, scroll views along the scroll axis |

Three consequences surprise everybody once:

```dart
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: Scaffold(body: const Demo())));

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // 1. A child cannot be bigger than its constraints allow. Inside a
        //    ListView the width is tight (the viewport width), so this box is
        //    as wide as the screen, not 100 pixels.
        Container(width: 100, height: 50, color: Colors.red),

        // 2. Align/Center loosen the constraints, so now the 100x50 is honoured.
        Align(
          alignment: Alignment.centerLeft,
          child: Container(width: 100, height: 50, color: Colors.green),
        ),

        // 3. A child that wants "as big as possible" in an unbounded direction
        //    is an error. A ListView inside a ListView without a height would
        //    throw; giving it a fixed height fixes it.
        SizedBox(
          height: 120,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (var i = 0; i < 10; i++)
                Container(width: 80, margin: const EdgeInsets.all(4), color: Colors.blue),
            ],
          ),
        ),
      ],
    );
  }
}
```

The error messages map to the protocol directly:

| Error text | What the protocol says happened | Typical fix |
| --- | --- | --- |
| `A RenderFlex overflowed by 42 pixels on the right.` | `Row` children's natural widths add up to more than the `Row`'s max width | Wrap the long child in `Expanded` or `Flexible`; give `Text` `overflow: TextOverflow.ellipsis`; switch to `Wrap`. |
| `Vertical viewport was given unbounded height.` | A `ListView` was placed where the height constraint is infinite (inside a `Column`) | Wrap the list in `Expanded` (if inside a `Column`), or give it a height. Avoid `shrinkWrap: true` on long lists. |
| `RenderBox was not laid out` | Usually a follow-on error from an earlier layout exception | Scroll up in the log to the first exception. |
| `BoxConstraints forces an infinite width.` | A child asked for `double.infinity` inside an unbounded axis | Constrain the parent, or use `Expanded` instead of `width: double.infinity` inside a `Row`. |

### 2.4 Flex Layout: `Row`, `Column`, `Expanded`, `Flexible` and `spacing`

`Row` and `Column` are the same `Flex` render object with a different direction. They lay out in two passes:

```mermaid
flowchart TD
    A["Flex receives constraints"] --> B["Pass 1: lay out non-flex children with an unbounded main axis"]
    B --> C["Sum their sizes, subtract from the max main-axis extent"]
    C --> D["Pass 2: split the remaining space among Expanded / Flexible by flex factor"]
    D --> E["Position children using mainAxisAlignment and spacing"]
    E --> F["Align each child on the cross axis with crossAxisAlignment"]
```

```dart
import 'package:flutter/material.dart';

class Toolbar extends StatelessWidget {
  const Toolbar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,                                   // gap between children (3.27+)
      children: [
        const Icon(Icons.menu),
        // Expanded: tight main-axis constraint, so the Text gets exactly the
        // leftover width and ellipsizes instead of overflowing.
        Expanded(
          child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        // Flexible (loose fit): may take up to its share, but can be smaller.
        Flexible(
          child: Chip(label: const Text('beta')),
        ),
        IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
      ],
    );
  }
}
```

| Widget / property | Main-axis constraint it gives the child | Use it for |
| --- | --- | --- |
| Plain child | Unbounded (child picks its natural size) | Icons, buttons, fixed-size items |
| `Expanded(flex: n)` | Tight: exactly its share of the remaining space | The one child that should fill the leftover space |
| `Flexible(flex: n)` | Loose: up to its share | A child that may shrink but should not grow beyond its content |
| `Spacer()` | An empty `Expanded` | Pushing siblings apart |
| `spacing:` | Not a child; fixed gap between children | Uniform gaps without `SizedBox` children |
| `mainAxisSize: MainAxisSize.min` | Flex shrinks to fit its children | A `Column` inside a `Card` or dialog |
| `crossAxisAlignment: CrossAxisAlignment.stretch` | Forces children to the cross-axis max | Full-width buttons in a `Column` |

### 2.5 Layering with `Stack`, `Positioned` and `Align`

`Stack` paints its children in order, each on top of the previous one. Non-positioned children are aligned by `alignment`; `Positioned` children are placed by edges relative to the stack.

```dart
import 'package:flutter/material.dart';

class AvatarWithBadge extends StatelessWidget {
  const AvatarWithBadge({super.key, required this.initials, required this.unread});

  final String initials;
  final int unread;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Stack(
      clipBehavior: Clip.none,                // let the badge hang over the edge
      children: [
        CircleAvatar(radius: 28, child: Text(initials)),
        if (unread > 0)
          Positioned(
            right: -4,
            top: -4,
            child: DecoratedBox(
              decoration: BoxDecoration(color: colors.error, shape: BoxShape.circle),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Text(
                  '$unread',
                  style: TextStyle(color: colors.onError, fontSize: 12),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
```

| Need | Widget | Note |
| --- | --- | --- |
| Overlap children | `Stack` | Size comes from the largest non-positioned child unless `fit: StackFit.expand`. |
| Pin to edges inside a stack | `Positioned`, `Positioned.fill` | Only valid as a direct child of `Stack`. |
| Place one child inside available space | `Align`, `Center` | Loosens constraints; sizes itself as large as allowed. |
| Show one of several children, keep the others' state | `IndexedStack` | All children stay mounted; good for tab bodies. |
| Overlays above everything (tooltips, menus) | `Overlay`, `OverlayPortal` | Escapes the parent's clip and layout. |

### 2.6 Scrolling: `ListView.builder`, Slivers and Lazy Building

A scroll view gives its children an **unbounded** constraint along the scroll axis and builds only what is visible plus a cache area. The builder constructors are the lazy ones.

```dart
import 'package:flutter/material.dart';

class ContactList extends StatelessWidget {
  const ContactList({super.key, required this.names});

  final List<String> names;

  @override
  Widget build(BuildContext context) {
    // Builds rows on demand: 10 000 names cost the same as the ~15 visible.
    return ListView.separated(
      itemCount: names.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) => ListTile(
        leading: CircleAvatar(child: Text(names[index][0])),
        title: Text(names[index]),
      ),
    );
  }
}
```

The starter's `HomePage` uses `ListView(children: [...])`. That is fine for a short, fixed list (7 stages); for data of unknown length, use `ListView.builder` so off-screen rows are never built.

Every scroll view is built from **slivers**: render objects that lay out a portion of a scrollable viewport and receive `SliverConstraints` (scroll offset, remaining paint extent) instead of `BoxConstraints`. Use `CustomScrollView` when one scrollable needs mixed content:

```dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('Profile')),   // collapses on scroll
          const SliverToBoxAdapter(                            // one box child
            child: Padding(padding: EdgeInsets.all(16), child: Text('Recent posts')),
          ),
          SliverGrid.count(                                    // lazy grid
            crossAxisCount: 3,
            children: [for (var i = 0; i < 30; i++) Card(child: Center(child: Text('$i')))],
          ),
          SliverList.builder(                                  // lazy list
            itemCount: 50,
            itemBuilder: (_, i) => ListTile(title: Text('Comment $i')),
          ),
        ],
      ),
    );
  }
}
```

```mermaid
flowchart LR
    VP["Viewport (CustomScrollView)"] -->|"SliverConstraints: scrollOffset, remainingPaintExtent"| S1["SliverAppBar"]
    VP --> S2["SliverToBoxAdapter"]
    VP --> S3["SliverGrid"]
    VP --> S4["SliverList"]
    S2 -->|"BoxConstraints"| B["Padding + Text"]
    S1 -->|"SliverGeometry: scrollExtent, paintExtent"| VP
```

| Option | Lazy | Use it for | Avoid |
| --- | --- | --- | --- |
| `ListView(children:)` | Builds all children up front | Short, fixed lists | Data-driven lists |
| `ListView.builder` / `.separated` | Yes | Long or unknown-length lists | Nothing; this is the default |
| `shrinkWrap: true` | No (measures every child) | A short list inside another scroll view | Long lists; it defeats laziness |
| `CustomScrollView` + slivers | Yes | Collapsing headers, mixed lists and grids in one scroll | One plain list (unnecessary complexity) |
| `SingleChildScrollView` | No | A form or page slightly taller than the screen | Lists of items |

### 2.7 Responsive and Adaptive Layout

**Responsive** means the layout adapts to the space available. **Adaptive** means the app behaves the way the platform expects (navigation patterns, input methods, dialogs). Both start from the right source of truth:

| API | Gives you | Rebuilds when | Use it for |
| --- | --- | --- | --- |
| `LayoutBuilder` | The constraints from the parent | The parent's constraints change | Components that adapt to their slot (the starter's metric row) |
| `MediaQuery.sizeOf(context)` | The size of the whole view | Only the size changes | Page-level breakpoints |
| `MediaQuery.of(context)` | Everything: size, padding, text scaler, brightness | Any of those change | Rarely; prefer the specific `xxxOf` getters |
| `MediaQuery.paddingOf(context)` | Safe-area insets | Insets change | Notches and system bars (or use `SafeArea`) |
| `Theme.of(context).platform` | Target platform | Theme changes | Adaptive behaviour (Cupertino vs Material affordances) |

The starter's `HomePage` puts the two metric cards in a `Row` when its slot is at least 600 logical pixels wide, and in a `Column` otherwise:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= wideBreakpoint) {
      return Row(
        spacing: 12,
        children: [for (final card in metrics) Expanded(child: card)],
      );
    }
    return Column(spacing: 12, children: metrics);
  },
),
```

`LayoutBuilder` is preferred over `MediaQuery` here because the cards care about their own slot. If the same widget is later placed in a side panel on a tablet, it still chooses correctly.

A page-level example using window-size classes in the spirit of Material 3's compact, medium and expanded widths:

```dart
import 'package:flutter/material.dart';

enum WindowSize { compact, medium, expanded }

WindowSize windowSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return WindowSize.compact;
  if (width < 840) return WindowSize.medium;
  return WindowSize.expanded;
}

class Shell extends StatelessWidget {
  const Shell({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    const destinations = [
      (icon: Icons.home, label: 'Home'),
      (icon: Icons.settings, label: 'Settings'),
    ];
    return switch (windowSizeOf(context)) {
      WindowSize.compact => Scaffold(
        body: body,
        bottomNavigationBar: NavigationBar(
          destinations: [
            for (final d in destinations)
              NavigationDestination(icon: Icon(d.icon), label: d.label),
          ],
        ),
      ),
      _ => Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: 0,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in destinations)
                  NavigationRailDestination(icon: Icon(d.icon), label: Text(d.label)),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      ),
    };
  }
}
```

Lock the orientation only when the content truly requires it (a camera viewfinder). Tablets, foldables, desktop windows and Android's large-screen rules increasingly ignore or penalise orientation locks.

### 2.8 Data Down, Events Up: Constructor Parameters and Callbacks

Widgets receive data through their constructors and report user actions through callbacks. A child never reaches up to change its parent. The starter's `StageTile` is the pattern in its smallest form:

```dart
class StageTile extends StatelessWidget {
  const StageTile({super.key, required this.stage, required this.onChanged});

  final RoadmapStage stage;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: CheckboxListTile(
        value: stage.completed,
        onChanged: (value) => onChanged(value ?? false),
        title: Text('Stage ${stage.number}: ${stage.title}'),
        subtitle: Text(stage.focus),
      ),
    );
  }
}
```

```mermaid
sequenceDiagram
    participant User
    participant Tile as StageTile
    participant Page as HomePage
    participant Ctrl as ProgressController
    participant Scope as ProgressScope
    User->>Tile: taps checkbox
    Tile->>Page: onChanged(true)
    Page->>Ctrl: setCompleted(3, completed: true)
    Ctrl->>Ctrl: replace list, notifyListeners()
    Ctrl->>Scope: listener fires
    Scope->>Page: marks dependents dirty
    Page->>Tile: next frame: new StageTile(stage: completed copy)
```

| Line / API | Role | What happens at runtime |
| --- | --- | --- |
| `final RoadmapStage stage` | Data in | The tile renders whatever it is given; it has no copy of its own. |
| `ValueChanged<bool>` | Event out | A `typedef` for `void Function(bool)`. Other common ones: `VoidCallback`, `ValueSetter<T>`, `ValueGetter<T>`. |
| `value ?? false` | Adapts the API | `CheckboxListTile` reports `bool?` because tristate checkboxes can be `null`. |
| `onChanged: null` (not used here) | Disables the control | Material controls render disabled when the callback is `null`; the starter's reset buttons rely on this. |

The tile is trivial to test and reuse because it does not know where state lives. Stage 3 covers who should own that state.

### 2.9 Material 3 Theming

Material 3 has been the default since Flutter 3.16. A theme is a `ThemeData` object near the root; widgets read it through `Theme.of(context)` and rebuild when it changes.

```dart
import 'package:flutter/material.dart';

ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF02569B),
    brightness: brightness,
  );
  return ThemeData(
    colorScheme: scheme,
    // Component themes set defaults once instead of styling every instance.
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
    ),
  );
}

void main() => runApp(
  MaterialApp(
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    themeMode: ThemeMode.system,
    home: const Scaffold(body: Center(child: Text('Themed'))),
  ),
);
```

| Theme piece | What it holds | Read it with |
| --- | --- | --- |
| `ColorScheme` | Semantic roles: `primary`, `onPrimary`, `surface`, `surfaceContainer*`, `error`, `outline` ... | `Theme.of(context).colorScheme` |
| `TextTheme` | Type scale: `displayLarge` ... `labelSmall` | `Theme.of(context).textTheme` |
| Component themes | Defaults for `Card`, `FilledButton`, `AppBar`, `InputDecoration` ... | Applied automatically |
| `ThemeExtension<T>` | Your own design tokens (brand gradients, spacing) | `Theme.of(context).extension<T>()` |

Use colour **roles**, not literal colours, in widgets. `colors.primary` works in light, dark and high-contrast themes; `Color(0xFF02569B)` works in one. This is why the rewritten `MetricCard` has no hard-coded colours, while the original starter's `Color(0xFF1E293B).withOpacity(0.7)` broke in light mode and used a deprecated API.

To theme one subtree differently, wrap it in `Theme(data: Theme.of(context).copyWith(...), child: ...)`.

### 2.10 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| `ListView` directly inside a `Column` | `Vertical viewport was given unbounded height.` | Wrap the `ListView` in `Expanded`, or give it a fixed height. |
| Long `Text` in a `Row` | `A RenderFlex overflowed by N pixels on the right.` and yellow-black stripes | Wrap the text in `Expanded` or `Flexible` with `overflow: TextOverflow.ellipsis`. |
| `Expanded` outside a `Flex` | `Incorrect use of ParentDataWidget.` | `Expanded`, `Flexible` and `Spacer` must be direct children of `Row`, `Column` or `Flex`. `Positioned` must be a direct child of `Stack`. |
| `Container(width: 100)` ignored | Box fills the whole width | The parent passed tight constraints. Wrap in `Align`/`Center`, or set the size on the parent. |
| `shrinkWrap: true` on a long nested list | Scroll jank, slow first frame | Use one `CustomScrollView` with slivers instead of nested lists. |
| `ListView(children: hugeList.map(...).toList())` | Slow screen open, high memory | `ListView.builder` with `itemCount`. |
| Hard-coded colours | Unreadable text in dark mode | Use `ColorScheme` roles. |
| `MediaQuery.of(context).size` everywhere | Widgets rebuild on keyboard open and every inset change | Use `MediaQuery.sizeOf(context)` or `LayoutBuilder`. |
| Side effects in `build` | Duplicate network calls, `setState() or markNeedsBuild() called during build.` | Move work to `initState`, event handlers or controllers. |
| Deep nesting in one `build` method | Unreadable code, rebuilding more than needed | Extract widget classes. |

### 2.11 Best Practices

- **Add `const` wherever the analyser allows it:** `const` subtrees are canonicalised and skipped when the parent rebuilds.
- **Extract widget classes, not helper methods, for reusable pieces:** they get their own element, can be `const` and are testable alone.
- **Pick the layout widget by the constraint you need:** `Expanded` for tight fill, `Flexible` for loose, `Align` to loosen, `SizedBox` to tighten.
- **Default to builder constructors for lists:** laziness is free and prevents the slow-screen bug before it ships.
- **Prefer `LayoutBuilder` for components and `MediaQuery.sizeOf` for pages:** components then work in any slot.
- **Style through `ThemeData` and component themes:** one change updates every screen and dark mode keeps working.
- **Give interactive targets at least 48x48 logical pixels:** it is the Material and accessibility minimum (`kMinInteractiveDimension`).
- **Turn on debug paint (`p` in `flutter run`) when layout surprises you:** you see every box's bounds and padding.

### 2.12 Hands-on Exercise

Build a `ProfileHeader` widget:

- An avatar on the left with an unread badge (section 2.5), a name and a one-line bio on the right that ellipsizes instead of overflowing (section 2.4).
- Below 600 logical pixels of width the avatar sits above the text; at 600 or more it sits to the left (section 2.7).
- All colours come from `Theme.of(context).colorScheme`.

Expected result: no overflow stripes at any window width when you drag the Chrome window from 320 to 1400 pixels wide; the layout switches at 600. Write a widget test that pumps the widget inside `SizedBox(width: 400)` and `SizedBox(width: 800)` and asserts with `find.byType(Row)` / `find.byType(Column)` which layout was chosen.

Reference: the same adaptive pattern is implemented in `lib/screens/home_page.dart` (`wideBreakpoint`), and `test/widgets/metric_card_test.dart` shows how to pump a single widget inside `MaterialApp`.

[Back to top ⤴️](#-table-of-contents)

---

## 3. Stage 3: State & Reactivity

Flutter's UI is a function of state: change the state, ask for a rebuild, and the framework diffs the new widget tree against the element tree. This stage explains where state can live (a `State` object, an `InheritedWidget`, a `Listenable`), what each rebuild costs, how keys decide which state belongs to which widget, and how to avoid leaks. Prerequisites: Stages 1 and 2. Afterwards you can place every piece of state deliberately, and you will understand the primitives that Provider, Riverpod and Bloc (Stage 4) are built on.

```mermaid
flowchart TD
    Q1{"Does anything outside this widget read or change it?"} -->|No| L["Local: StatefulWidget + setState"]
    Q1 -->|Yes| Q2{"Shared by a small subtree?"}
    Q2 -->|"Yes, parent and a few children"| LIFT["Lift it to the common parent, pass values and callbacks down"]
    Q2 -->|"No, many widgets or several routes"| Q3{"Changes often or holds logic?"}
    Q3 -->|"Rarely changes, no logic"| INH["InheritedWidget (like Theme)"]
    Q3 -->|"Yes"| CN["ChangeNotifier / ValueNotifier exposed by InheritedNotifier or a DI package"]
```

### 3.1 Ephemeral State vs App State

| | Ephemeral (local) state | App (shared) state |
| --- | --- | --- |
| Examples | Current tab index, an expansion toggle, a text field's focus, an animation's progress, the starter's counter | Signed-in user, cart contents, settings, the starter's roadmap progress |
| Who reads it | One widget and maybe its children | Several widgets, often on different routes |
| Survives | As long as the widget is mounted | As long as the app (or a feature) runs; often persisted |
| Tool | `StatefulWidget` + `setState` | A `Listenable` (or Riverpod/Bloc) placed above the consumers |
| Testing | Widget test of that widget | Unit test of the controller, widget tests of consumers |

The starter has one of each on purpose. `CounterPanel` keeps its count in its own `State` because nothing else cares about it. The roadmap's completion flags are read by the metric cards, the progress bar, the reset action and every tile, so they live in `ProgressController`, above `MaterialApp`.

A common mistake is to move everything into global state "to be safe". It makes widgets harder to reuse and test, and it makes every change rebuild more than it should. Start local and lift state only when a second consumer appears.

### 3.2 `StatefulWidget` and the `State` Lifecycle

A `StatefulWidget` is still immutable. It creates a separate `State` object that the element keeps across rebuilds. The widget is the configuration; the `State` is the memory.

```mermaid
stateDiagram-v2
    [*] --> created: createState()
    created --> initialized: initState()
    initialized --> ready: didChangeDependencies()
    ready --> building: build()
    building --> ready: frame done
    ready --> building: setState() / dependency changed
    ready --> updated: parent rebuilt with new widget
    updated --> building: didUpdateWidget(old)
    ready --> inactive: deactivate() (removed from tree)
    inactive --> ready: reinserted in same frame (GlobalKey move)
    inactive --> disposed: dispose()
    disposed --> [*]
```

```dart
import 'dart:async';

import 'package:flutter/material.dart';

/// Shows how long it has been visible and restarts when [label] changes.
class ElapsedLabel extends StatefulWidget {
  const ElapsedLabel({super.key, required this.label});

  final String label;

  @override
  State<ElapsedLabel> createState() => _ElapsedLabelState();
}

class _ElapsedLabelState extends State<ElapsedLabel> {
  late Timer _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();               // always first
    _timer = _start();               // one-time setup; context is not usable for inherited lookups yet
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Called after initState and whenever an InheritedWidget read in build
    // (or here) changes. Safe place for Theme.of / MediaQuery lookups that
    // drive non-build work.
  }

  @override
  void didUpdateWidget(ElapsedLabel oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The parent rebuilt us with a new configuration. React to changes here;
    // the State object itself is the same one.
    if (oldWidget.label != widget.label) {
      _timer.cancel();
      _seconds = 0;
      _timer = _start();
    }
  }

  Timer _start() => Timer.periodic(
    const Duration(seconds: 1),
    (_) => setState(() => _seconds++),
  );

  @override
  void dispose() {
    _timer.cancel();                 // release everything you created
    super.dispose();                 // always last
  }

  @override
  Widget build(BuildContext context) => Text('${widget.label}: $_seconds s');
}
```

| Method | Called when | Do | Do not |
| --- | --- | --- | --- |
| `createState` | Element inflated | Return a new `State` | Pass data into the `State` constructor (read `widget` instead) |
| `initState` | Once, after the `State` is attached | Create controllers, timers, subscriptions | Call `Theme.of`/`MediaQuery.of` (use `didChangeDependencies`) |
| `didChangeDependencies` | After `initState`, then when an inherited dependency changes | Work that depends on inherited values | Expensive work that does not depend on them |
| `build` | Whenever the element is dirty | Describe the UI | Side effects |
| `didUpdateWidget` | Parent provides a new widget of the same type and key | Compare `oldWidget` with `widget`; resubscribe | Forget that `initState` will not run again |
| `deactivate` | Removed from the tree (may be reinserted this frame) | Rarely needed | Release resources (wait for `dispose`) |
| `dispose` | Removed permanently | Cancel timers, subscriptions; dispose controllers | Call `setState` |

The starter's `_LearnFlutterAppState` uses `dispose` to release its `ProgressController`, and `_CounterPanelState` reads `widget.initial` in a `late` field initialiser, which runs on first access during the first `build`.

### 3.3 What `setState` Actually Does

`setState` is small. In simplified form:

```dart
// Simplified from State.setState in the framework
void setState(VoidCallback fn) {
  assert(_debugLifecycleState != _StateLifecycle.defunct,
      'setState() called after dispose()');
  fn();                               // 1. run your mutation synchronously
  _element!.markNeedsBuild();         // 2. mark this element dirty
}

// Element.markNeedsBuild (simplified)
void markNeedsBuild() {
  if (dirty) return;                  // already scheduled: calling twice is cheap
  dirty = true;
  owner!.scheduleBuildFor(this);      // 3. add to the dirty list, request a frame
}
```

Consequences:

- **The rebuild is not immediate.** It happens at the next frame. Ten `setState` calls in one event handler cause one rebuild.
- **Only this element's subtree rebuilds.** Siblings and ancestors are untouched. Children whose widget instance is identical (for example `const`) are skipped.
- **The closure is mostly a convention.** The mutation could happen before the call, but keeping it inside makes the intent obvious to readers. The closure must be synchronous: passing an `async` function trips a debug assertion, because the framework cannot wait for it.

`setState` after an `await` is the classic crash:

```dart
import 'package:flutter/material.dart';

class Loader extends StatefulWidget {
  const Loader({super.key, required this.fetch});

  final Future<String> Function() fetch;

  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> {
  String? _data;

  Future<void> _load() async {
    final result = await widget.fetch();
    // The user may have left the screen while we waited. Without this check:
    // "setState() called after dispose()".
    if (!mounted) return;
    setState(() => _data = result);
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) => Text(_data ?? 'Loading...');
}
```

The same rule applies to `BuildContext`: after any `await`, check `mounted` (inside a `State`) or `context.mounted` (in a function that received a context) before using the context for navigation, snack bars or inherited lookups. The lint `use_build_context_synchronously` catches most cases.

### 3.4 Keys and Element Identity

Recall `Widget.canUpdate` from [1.6](#16-the-three-trees-widget-element-and-renderobject): an element is reused when the new widget has the same runtime type **and the same key**. Without keys, children of a multi-child widget are matched by position. That breaks when stateful items are reordered or removed.

```dart
import 'package:flutter/material.dart';

/// Each row has local state: its own text field.
class EditableRow extends StatefulWidget {
  const EditableRow({super.key, required this.label});

  final String label;

  @override
  State<EditableRow> createState() => _EditableRowState();
}

class _EditableRowState extends State<EditableRow> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(widget.label),
    subtitle: TextField(controller: _controller),
  );
}

class Rows extends StatelessWidget {
  const Rows({super.key, required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final label in labels)
          // Without the key, removing the first label shifts every State up
          // by one: the text typed into "A" now appears next to "B".
          EditableRow(key: ValueKey(label), label: label),
      ],
    );
  }
}
```

```mermaid
flowchart LR
    subgraph Before["Before: labels A, B, C"]
        A1["Element 1 / State 'typed for A'"]
        B1["Element 2 / State 'typed for B'"]
        C1["Element 3 / State 'typed for C'"]
    end
    subgraph NoKey["Remove A, no keys: matched by position"]
        A2["Element 1 shows B, keeps 'typed for A'"]
        B2["Element 2 shows C, keeps 'typed for B'"]
    end
    subgraph WithKey["Remove A, ValueKey: matched by key"]
        B3["Element 2 shows B, 'typed for B'"]
        C3["Element 3 shows C, 'typed for C'"]
    end
    Before --> NoKey
    Before --> WithKey
```

| Key | Identity based on | Use it for | Watch out |
| --- | --- | --- | --- |
| `ValueKey<T>(value)` | `==` of the value | Items with a stable id (`ValueKey(todo.id)`); the starter's `ValueKey(stage.number)` | Two siblings with equal values throw `Duplicate keys found.` |
| `ObjectKey(object)` | `identical()` of an object | Items without a natural id where the instance is stable | New instances every build mean new state every build |
| `UniqueKey()` | Nothing; never equal to another | Forcing a fresh `State` (reset a form, replay an animation) | Creating it inside `build` resets the state on every rebuild |
| `GlobalKey<T>()` | Unique across the whole app | Reaching a `State` (`FormState`), moving a subtree without losing state, reading a `RenderBox` size | Expensive; must not be recreated in `build`; one widget per key |
| `PageStorageKey` | A value key that also saves scroll offset | Lists inside tabs that should keep their position | Only works with a `PageStorage` ancestor (provided by `Scaffold` routes) |

Keys only matter **among siblings** of the same parent, except `GlobalKey`. Put the key on the outermost widget of each item, because that is the one the parent compares.

### 3.5 `InheritedWidget` and `BuildContext` Lookups

How does `Theme.of(context)` find the theme without passing it through every constructor? Each element keeps a map from `InheritedWidget` type to the nearest ancestor element of that type, so the lookup is constant time, not a walk up the tree. Calling `dependOnInheritedWidgetOfExactType<T>()` also **registers the caller as a dependent**. When that inherited widget is rebuilt with data that its `updateShouldNotify` says is different, every dependent is marked dirty.

```dart
import 'package:flutter/material.dart';

/// Read-only configuration shared with a subtree, like Theme.
class AppConfig extends InheritedWidget {
  const AppConfig({super.key, required this.apiBaseUrl, required super.child});

  final String apiBaseUrl;

  static AppConfig of(BuildContext context) {
    final config = context.dependOnInheritedWidgetOfExactType<AppConfig>();
    assert(config != null, 'No AppConfig above this context');
    return config!;
  }

  /// Reads without subscribing: use in callbacks, not in build.
  static AppConfig read(BuildContext context) {
    final element = context.getElementForInheritedWidgetOfExactType<AppConfig>();
    return element!.widget as AppConfig;
  }

  @override
  bool updateShouldNotify(AppConfig oldWidget) => apiBaseUrl != oldWidget.apiBaseUrl;
}
```

```mermaid
sequenceDiagram
    participant Root as Parent of AppConfig
    participant Inh as AppConfig element
    participant Dep as Dependent (called of)
    participant Other as Non-dependent sibling
    Dep->>Inh: dependOnInheritedWidgetOfExactType()
    Inh->>Inh: record Dep in dependents
    Root->>Inh: rebuild with new apiBaseUrl
    Inh->>Inh: updateShouldNotify(old) is true
    Inh->>Dep: didChangeDependencies + markNeedsBuild
    Note over Other: not rebuilt
```

A plain `InheritedWidget` holds immutable data; to change it you rebuild the widget above it with new values. When the data is a mutable object that notifies, use **`InheritedNotifier`**: it subscribes to a `Listenable` and notifies dependents whenever the listenable fires. That is exactly the starter's `ProgressScope`:

```dart
class ProgressScope extends InheritedNotifier<ProgressController> {
  const ProgressScope({
    super.key,
    required ProgressController controller,
    required super.child,
  }) : super(notifier: controller);

  static ProgressController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ProgressScope>();
    assert(scope != null, 'No ProgressScope found above this widget.');
    return scope!.notifier!;
  }
}
```

| Line / API | Role | What happens at runtime |
| --- | --- | --- |
| `extends InheritedNotifier<ProgressController>` | Inherited widget bound to a `Listenable` | Its element adds a listener to the controller when mounted and removes it when unmounted. |
| `super(notifier: controller)` | Hands the controller to the base class | The base class compares `notifier` instances and listens to it. |
| `dependOnInheritedWidgetOfExactType` | Lookup plus subscription | `HomePage` becomes a dependent; each `notifyListeners()` rebuilds it next frame. |
| `assert(scope != null, ...)` | Developer-friendly failure | In debug, a missing scope produces a clear message instead of a null error. |
| `scope!.notifier!` | Returns the controller | Callers use it both to read (`progress.percent`) and to act (`progress.setCompleted`). |

This is the mechanism `package:provider` wraps, with less boilerplate and with `context.watch` / `context.read` / `context.select`.

### 3.6 Listenables: `ChangeNotifier`, `ValueNotifier` and Their Builders

`Listenable` is the framework's observer interface: `addListener`, `removeListener`. The two implementations you will use most:

| Class | Holds | Notifies when | Use it for |
| --- | --- | --- | --- |
| `ValueNotifier<T>` | One value | `value` is set to something `!=` the old value | A single piece of shared state: selected id, theme mode, a flag |
| `ChangeNotifier` | Whatever fields you define | You call `notifyListeners()` | A controller with several fields and methods: the starter's `ProgressController` |
| `Animation<T>`, `ScrollController`, `TextEditingController` | Framework-specific state | On tick, scroll, edit | Already `Listenable`s you can rebuild from |

The starter's controller:

```dart
class ProgressController extends ChangeNotifier {
  ProgressController(List<RoadmapStage> stages)
    : _stages = List.unmodifiable(stages);

  List<RoadmapStage> _stages;

  List<RoadmapStage> get stages => _stages;

  int get completedCount => _stages.where((s) => s.completed).length;

  int get percent {
    if (_stages.isEmpty) return 0;
    return (completedCount * 100 / _stages.length).round();
  }

  void setCompleted(int number, {required bool completed}) {
    final index = _stages.indexWhere((s) => s.number == number);
    if (index == -1) {
      throw ArgumentError.value(number, 'number', 'no stage with this number');
    }
    if (_stages[index].completed == completed) return;

    final next = [..._stages];
    next[index] = next[index].copyWith(completed: completed);
    _stages = List.unmodifiable(next);
    notifyListeners();
  }
}
```

| Line / API | Role | What happens at runtime |
| --- | --- | --- |
| `List.unmodifiable(stages)` | Encapsulation | `controller.stages.add(...)` throws `UnsupportedError`; only the controller's methods change state. A test asserts this. |
| Derived getters (`completedCount`, `percent`) | Computed state | No duplicated fields that could drift out of sync. |
| `if (... == completed) return;` | Skip no-ops | No notification, no rebuild, when nothing changed. A test asserts zero notifications. |
| `[..._stages]` then replace one item | Copy-on-write | The old list is never mutated, so anyone holding it sees a consistent snapshot. |
| `notifyListeners()` | Broadcast | Calls every listener synchronously; `ProgressScope` turns that into rebuilds on the next frame. |

To rebuild only a small part of the tree from a listenable without an inherited widget, use the builders:

```dart
import 'package:flutter/material.dart';

final themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    // Only the Switch rebuilds when themeMode changes.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, child) => SwitchListTile(
        title: child!,
        value: mode == ThemeMode.dark,
        onChanged: (dark) => themeMode.value = dark ? ThemeMode.dark : ThemeMode.light,
      ),
      // `child` is built once and passed back in: use it for the parts of
      // the subtree that do not depend on the value.
      child: const Text('Dark mode'),
    );
  }
}

class CompletedBadge extends StatelessWidget {
  const CompletedBadge({super.key, required this.controller});

  final Listenable controller;

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder works with any Listenable, including ChangeNotifier
    // and Listenable.merge([a, b]).
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => const Icon(Icons.check),
    );
  }
}
```

`InheritedNotifier` versus `ListenableBuilder`: the inherited version makes the state reachable from any descendant without passing it down; the builder version needs a reference but limits the rebuild to exactly the builder's subtree. Large apps use both: a scope (or a DI package) to find the object, and builders or `select` to rebuild narrowly.

### 3.7 Controllers, Ownership and Disposal

Many framework objects hold native resources or listeners and must be disposed by whoever created them: `TextEditingController`, `ScrollController`, `PageController`, `TabController`, `AnimationController`, `FocusNode`, `StreamSubscription`, `Timer`, and your own `ChangeNotifier`s.

The rule: **the `State` that creates it disposes it.** An object passed in through the constructor belongs to the caller.

```dart
import 'package:flutter/material.dart';

class SearchBox extends StatefulWidget {
  const SearchBox({super.key, this.controller, required this.onSubmitted});

  /// Optional external controller. If given, the caller owns it.
  final TextEditingController? controller;
  final ValueChanged<String> onSubmitted;

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  TextEditingController? _owned;
  final _focus = FocusNode();

  TextEditingController get _effective => widget.controller ?? (_owned ??= TextEditingController());

  @override
  void didUpdateWidget(SearchBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Caller switched from external to internal controller (or back): keep the text.
    if (oldWidget.controller != null && widget.controller == null) {
      _owned = TextEditingController(text: oldWidget.controller!.text);
    }
  }

  @override
  void dispose() {
    _owned?.dispose();      // only what we created
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _effective,
    focusNode: _focus,
    textInputAction: TextInputAction.search,
    onSubmitted: widget.onSubmitted,
  );
}
```

That "optional external controller" pattern is how `TextField` itself is written. It lets simple callers ignore the controller and lets advanced callers drive the field programmatically.

Animation controllers need a `TickerProvider` so they stop ticking when the widget is not visible:

```dart
import 'package:flutter/material.dart';

class Pulse extends StatefulWidget {
  const Pulse({super.key, required this.child});

  final Widget child;

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,                              // ticks only while this route is visible
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween(begin: 0.4, end: 1.0).animate(_controller),
    child: widget.child,
  );
}
```

Forgetting `dispose` shows up as `A ... was used after being disposed.` when the order is wrong, or silently as memory growth when it is missing. DevTools' memory view and the `leak_tracker` package (built into `flutter_test`) find the missing ones.

### 3.8 Immutable Models and Equality

Widgets compare configuration to decide what to do: `updateShouldNotify`, `didUpdateWidget`, `ValueNotifier`'s "only notify when `!=`" and `ValueKey` all use `==`. Mutable models break those comparisons, because the old and new reference are the same object.

```dart
// Mutable: the ValueNotifier never notifies because the list is the same object.
final items = ValueNotifier<List<String>>(['a']);
void addBroken(String s) => items.value.add(s);                // no rebuild

// Immutable: a new list is a new value, so listeners fire.
void addFixed(String s) => items.value = [...items.value, s];  // rebuild
```

The starter's model is immutable with value equality:

```dart
class RoadmapStage {
  const RoadmapStage({
    required this.number,
    required this.title,
    required this.focus,
    this.completed = false,
  });

  final int number;
  final String title;
  final String focus;
  final bool completed;

  RoadmapStage copyWith({bool? completed}) {
    return RoadmapStage(
      number: number,
      title: title,
      focus: focus,
      completed: completed ?? this.completed,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RoadmapStage &&
        other.number == number &&
        other.title == title &&
        other.focus == focus &&
        other.completed == completed;
  }

  @override
  int get hashCode => Object.hash(number, title, focus, completed);
}
```

| Approach | Equality | Boilerplate | Notes |
| --- | --- | --- | --- |
| Hand-written `==`/`hashCode`/`copyWith` (the starter) | Value | Most | No dependencies; easy to forget a field when adding one |
| Records `({int id, String name})` | Structural, built in | None | No methods, no named type for `copyWith`; good for small local tuples |
| `package:equatable` | Value via a `props` list | Low | Still hand-written `copyWith` |
| `package:freezed` (code generation) | Value, deep collections | Lowest after setup | Generates `copyWith`, `==`, JSON and sealed unions; adds a build step |

Collections inside models need care: two different `List` instances with the same contents are not `==` in Dart. Either compare with `listEquals` from `package:flutter/foundation.dart`, wrap them in unmodifiable views and replace them on change (as the controller does), or let `freezed` generate deep equality.

### 3.9 Choosing a State Management Approach

Everything in the ecosystem is built from the primitives in this stage. The difference is in ergonomics, testability and how they scale with team size.

| Approach | Built on | Strengths | Costs | Fits |
| --- | --- | --- | --- | --- |
| `setState` | `State` | Zero dependencies, obvious | Local only | Ephemeral UI state everywhere |
| `InheritedNotifier` + `ChangeNotifier` (the starter) | Framework only | No packages, explicit | Boilerplate for each scope; no `select` | Small apps, libraries that must not pick a state package |
| `provider` | `InheritedWidget` | Thin, familiar, `context.watch/read/select` | Lookups by type at runtime; `ProviderNotFoundException` | Medium apps, teams moving up from `setState` |
| Riverpod | Its own container, not the widget tree | Compile-safe providers, auto-dispose, async states, overrides for tests | More concepts; code generation optional but common | Medium and large apps with heavy async data |
| Bloc / Cubit | Streams | Explicit events and states, strong tooling for tracing transitions | Most boilerplate | Large teams that want strict, auditable state transitions |
| Signals / MobX style | Fine-grained reactive graphs | Minimal rebuilds, little code | Less "Flutter-native"; debugging implicit dependencies | Teams coming from SolidJS/Vue/MobX |

Stage 4 builds the same feature with Provider, Riverpod and Bloc side by side. The decision criteria that matter more than the library: one source of truth per piece of data, state that is testable without widgets, and rebuilds that are as narrow as the data that changed.

### 3.10 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| `setState` after an `await` on a disposed widget | `setState() called after dispose(): _LoaderState#1a2b3(lifecycle state: defunct, not mounted)` | Check `if (!mounted) return;` after every `await`. |
| Using `BuildContext` across an async gap | Lint `use_build_context_synchronously`; navigation from an unmounted context throws | Check `context.mounted` before using the context. |
| Calling `setState` inside `build` | `setState() or markNeedsBuild() called during build.` | Move the change to an event handler, or schedule it with `WidgetsBinding.instance.addPostFrameCallback`. |
| Stateful list items without keys | Text, checkboxes or animations stick to the wrong row after a delete or reorder | Give each item `ValueKey(item.id)`. |
| `UniqueKey()` or `GlobalKey()` created inside `build` | State resets on every rebuild; text fields lose focus as you type | Create keys once, in a `State` field. |
| Duplicate `ValueKey`s among siblings | `Duplicate keys found. If multiple keyed widgets exist as children of another widget, they must have unique keys.` | Use an id that is unique within the list. |
| Mutating a list held by a `ValueNotifier` | UI does not update | Assign a new list (`value = [...value, item]`). |
| Not disposing controllers and notifiers | Memory growth; `leak_tracker` failures in tests; `A TextEditingController was used after being disposed.` when order is wrong | Dispose in `dispose()`, only what you created, before `super.dispose()`. |
| `Theme.of(context)` in `initState` | `dependOnInheritedWidgetOfExactType<_InheritedTheme>() or dependOnInheritedElement() was called before _MyState.initState() completed.` | Move the lookup to `didChangeDependencies` or `build`. |
| `ProgressScope.of(context)` with a context above the scope | Assertion `No ProgressScope found above this widget.` | Use a context from a widget below the scope (add a `Builder` if needed). |
| Putting everything in one global notifier | Every change rebuilds the whole app | Split state by feature and rebuild narrowly with builders or `select`. |

### 3.11 Best Practices

- **Start with local state and lift it only when a second consumer appears:** widgets stay reusable and rebuilds stay small.
- **Keep models immutable and give them value equality:** every framework comparison (`==` in notifiers, keys, `updateShouldNotify`) then works as expected.
- **Expose read-only views of state from controllers:** only the controller's methods can change it, which makes bugs traceable.
- **Skip no-op notifications:** an early return when nothing changed saves a full rebuild.
- **Check `mounted` after every `await` in a `State`:** it is the single most common Flutter crash.
- **Key stateful items in dynamic lists by a stable id:** state follows the data, not the position.
- **Dispose what you create, in reverse order of creation, before `super.dispose()`:** leaks and use-after-dispose errors disappear.
- **Unit-test controllers without widgets:** the starter's `progress_controller_test.dart` runs in milliseconds and covers the logic the UI depends on.
- **Pass state down as values and events up as callbacks to leaf widgets:** leaves like `StageTile` stay independent of the state solution, so swapping Provider for Riverpod later touches only the screens.

### 3.12 Hands-on Exercise

Extend the starter project:

1. Add a "Hide completed" filter. Store the flag in a `ValueNotifier<bool>` created and disposed by a new `StatefulWidget` that wraps `HomePage`'s list, and rebuild the list with `ValueListenableBuilder`.
2. Make sure ticking a stage while the filter is on removes the tile without moving another tile's checkbox animation onto it (keys, section 3.4).
3. Add a `toggle(int number)` method to `ProgressController` and a unit test proving it notifies exactly once per call.
4. Add a widget test: tick stage 1, turn on the filter, and expect `find.text('Stage 1: ...')` to find nothing while `find.text('14%')` still finds one widget.

Expected output: `flutter test` passes with your new tests added to the existing 16.

Reference points in the repo: `lib/state/progress_controller.dart` (controller pattern and no-op guard), `lib/screens/home_page.dart` (`ValueKey(stage.number)`), `test/state/progress_controller_test.dart` (counting notifications) and `test/app_test.dart` (driving the app through taps).

[Back to top ⤴️](#-table-of-contents)

---

## 4. Stage 4: Navigation, Async & Dependency Injection

Apps have more than one screen and talk to the outside world. This stage covers the imperative `Navigator` and the declarative Router API, `go_router` with deep links, redirects and nested navigation, Dart's `Future` and `Stream` model as it meets the widget tree (`FutureBuilder`, `StreamBuilder`, async gaps), and how dependency injection with Provider, Riverpod and Bloc builds on the Stage 3 primitives.

Planned sections: `Navigator` 1.0 push/pop and route results; Router API and URL strategies on the web; `go_router` routes, `ShellRoute`/`StatefulShellRoute`, redirects for auth; Futures, the event loop and microtasks; `FutureBuilder` and `StreamBuilder` without refetch-on-rebuild bugs; dependency injection compared (Provider, Riverpod, Bloc, `get_it`); pitfalls, best practices and a hands-on exercise.

[Back to top ⤴️](#-table-of-contents)

---

## 5. Stage 5: Forms, Networking, Persistence & Testing

This stage turns the app into something that accepts input, talks HTTP and survives restarts, and proves it with tests at every level of the testing pyramid.

Planned sections: `Form`, `TextFormField` and validation; `package:http` and `dio` with timeouts, retries and cancellation; JSON serialization by hand and with `json_serializable`; loading, empty and error states with sealed classes; local persistence (`shared_preferences`, SQLite through `drift` or `sqflite`); unit, widget, golden and `integration_test` tests with fakes; pitfalls, best practices and a hands-on exercise.

[Back to top ⤴️](#-table-of-contents)

---

## 6. Stage 6: Performance, Accessibility & Release

This stage takes a working app to production: measuring and fixing jank, making the app usable with screen readers and large text, and building, signing and shipping it to every store and to the web.

Planned sections: implicit and explicit animations (`AnimatedContainer`, `AnimationController`, `Hero`); DevTools performance and memory views; rebuild minimisation (`const`, narrow listeners, `select`); `RepaintBoundary`, `saveLayer` costs and Impeller; images, lists and startup time; `Semantics`, focus traversal, contrast and text scaling; internationalisation with `gen-l10n`; flavors, `--dart-define-from-file`, obfuscation and split debug info; Android App Bundles, iOS archives, desktop installers, `flutter build web --wasm`; CI/CD; pitfalls, best practices and a hands-on exercise.

[Back to top ⤴️](#-table-of-contents)

---

## M1. Masterclass: The Rendering Pipeline and Impeller

How a frame is produced below the widget layer: `PipelineOwner`, layout and paint dirtiness, relayout and repaint boundaries, the layer tree, `SceneBuilder`, and how Impeller replaced runtime shader compilation with precompiled shaders. Includes a worked jank investigation and a production checklist.

[Back to top ⤴️](#-table-of-contents)

---

## M2. Masterclass: Custom RenderObjects and CustomPainter

When composition is not enough: writing a `CustomPainter`, then a `RenderBox` with its own layout, hit testing and semantics, wired up through `LeafRenderObjectWidget` and `MultiChildRenderObjectWidget`. Compares the cost and power of each level.

[Back to top ⤴️](#-table-of-contents)

---

## M3. Masterclass: Isolates and Concurrency

Dart's single-threaded event loop, `Isolate.run` and `compute`, long-lived worker isolates with ports, what can and cannot be sent between isolates, and how the merged platform and UI thread changes the cost of blocking work.

[Back to top ⤴️](#-table-of-contents)

---

## M4. Masterclass: Platform Interop with Channels, Pigeon and FFI

Calling Kotlin, Swift and C from Dart: `MethodChannel` and `EventChannel`, type-safe generated bindings with Pigeon, `dart:ffi` with `ffigen`, native assets, and when to write a plugin package. Native code is shown in Kotlin, Swift and C.

[Back to top ⤴️](#-table-of-contents)

---

## M5. Masterclass: Flagship Blueprint, a Production Flutter App End to End

A complete feature-first app that uses most of the guide: layered architecture, routing with auth redirects, offline-first data, tests at every level, flavors, CI/CD and release to mobile and web.

[Back to top ⤴️](#-table-of-contents)

---

## 7. Stage 7: Staff Flutter Engineer Interview Handbook & Cheatsheet

Forty or more questions with full answers, grouped by depth, followed by a one-page cheatsheet.

### 7.1 Core Concepts (Q1-Q10)

#### Q1. Why does Flutter draw its own widgets instead of using native platform controls, and what does that cost?

Flutter owns rendering end to end: the framework describes the UI, the engine rasterizes it with Impeller (or Skia on platforms that still use it), and the embedder only supplies a surface, input and platform services. That gives identical layout and visuals across platforms, avoids a per-frame bridge to native views, and lets one team ship a custom design system everywhere. The costs are that platform look-and-feel is re-implemented (Material and Cupertino libraries must track OS changes), every app carries the engine (several megabytes), and integrating native views (maps, web views) needs platform views, which have their own composition cost.

### 7.2 Internals & Performance (Q11-Q20)

Questions on build, layout and paint internals, keys, isolates and frame budgets are added with the Stage 4-6 material.

### 7.3 Architecture & Design (Q21-Q30)

Questions on state management choices, layering, modularisation and large-codebase concerns are added with the Stage 4-6 material.

### 7.4 Scenario & Debugging Questions (Q31-Q40)

Production scenarios (jank, leaks, crashes after `await`, store rejections) are added with the Stage 4-6 material.

### 7.5 Staff Cheatsheet

| Need | Flutter answer | Gotcha |
| --- | --- | --- |
| Local UI state | `StatefulWidget` + `setState` | Check `mounted` after `await` |
| Shared state | `ChangeNotifier` exposed by `InheritedNotifier`, Provider or Riverpod | Rebuild narrowly with builders or `select` |
| Preserve state across reorder | `ValueKey(item.id)` on the outermost item widget | Keys compare among siblings only |
| Fill leftover space in a `Row` | `Expanded` | Must be a direct child of `Flex` |
| Long list | `ListView.builder` | `shrinkWrap: true` disables laziness |
| Adapt to available space | `LayoutBuilder` | Constraints, not screen size |
| Page breakpoints | `MediaQuery.sizeOf(context)` | `MediaQuery.of` rebuilds on every inset change |
| Measure performance | `flutter run --profile` on a device | Debug mode is always slower |
| Gap between children | `Row(spacing: 8, ...)` | Flutter 3.27+ |
| Translucent colour | `color.withValues(alpha: 0.5)` | `withOpacity` is deprecated |

[Back to top ⤴️](#-table-of-contents)

---

## 🧪 Example Projects

| Project | Builds on | What you practise | Stretch goal |
| --- | --- | --- | --- |
| [Starter: Learn Flutter tracker](./lib/main.dart) (in this repo) | [Stage 1](#1-stage-1-toolchain-project-anatomy--the-rendering-model), [Stage 2](#2-stage-2-widgets-layout--composition), [Stage 3](#3-stage-3-state--reactivity) | Composition, adaptive layout, `setState`, `ChangeNotifier` + `InheritedNotifier`, keys, widget tests | Persist progress across restarts (Stage 5) |
| Unit converter | [2.4](#24-flex-layout-row-column-expanded-flexible-and-spacing), [3.2](#32-statefulwidget-and-the-state-lifecycle) | `TextField` controllers, local state, input formatting | Add history with an undo stack in a `ChangeNotifier` |
| Responsive photo gallery | [2.6](#26-scrolling-listviewbuilder-slivers-and-lazy-building), [2.7](#27-responsive-and-adaptive-layout) | `SliverGrid`, `LayoutBuilder` column counts, `Hero` transitions | Pinch-to-zoom detail view with `InteractiveViewer` |
| Kanban board | [3.4](#34-keys-and-element-identity), [3.6](#36-listenables-changenotifier-valuenotifier-and-their-builders) | Keys during reorder, `ReorderableListView`, shared board state | Drag between columns with `Draggable` and `DragTarget` |
| Pomodoro timer | [3.2](#32-statefulwidget-and-the-state-lifecycle), [3.7](#37-controllers-ownership-and-disposal) | `Timer` and `AnimationController` lifecycles, disposal | Keep counting in the background with a platform notification |
| Theming playground | [2.9](#29-material-3-theming) | `ColorScheme.fromSeed`, component themes, `ThemeExtension` | Export the chosen theme as Dart code |
| Expense tracker | [3.8](#38-immutable-models-and-equality), [3.9](#39-choosing-a-state-management-approach) | Immutable models, the same feature in Provider and Riverpod | Charts with `CustomPainter` (Masterclass M2) |

## 📝 Cheat Sheets

### CLI / Commands

```bash
# SDK and toolchain
flutter --version                     # SDK, engine, Dart versions
flutter doctor -v                     # diagnose platform toolchains
flutter upgrade                       # update the SDK on the current channel
flutter channel stable                # switch channel
flutter devices                       # list connected devices and simulators
flutter emulators --launch <id>       # start an Android emulator

# Projects
flutter create --org dev.example --platforms android,ios,web my_app
flutter create --platforms windows,macos,linux .   # add platforms to an existing app
flutter clean                         # delete build/ and .dart_tool/

# Dependencies
flutter pub get                       # resolve dependencies
flutter pub get --enforce-lockfile    # CI: fail instead of changing pubspec.lock
flutter pub add <pkg>                 # add a dependency
flutter pub add --dev <pkg>           # add a dev dependency
flutter pub outdated                  # see upgradable packages
flutter pub upgrade --major-versions  # bump constraints to latest majors

# Run and debug
flutter run -d chrome                 # debug build on a device
flutter run --profile                 # profile build for performance work
flutter run --release                 # release build
flutter attach                        # attach to an already running app

# Quality
dart format .                         # format
dart format --output=none --set-exit-if-changed lib test   # CI format check
flutter analyze                       # static analysis
dart fix --apply                      # apply automated migrations
flutter test                          # all tests
flutter test test/app_test.dart --plain-name "reset"   # one test by name
flutter test --coverage               # writes coverage/lcov.info

# Builds
flutter build apk --release
flutter build appbundle --release
flutter build ipa --release
flutter build web --release
flutter build web --wasm
flutter build macos | windows | linux
```

### Widgets and API Quick Reference

| Task | Code |
| --- | --- |
| Start an app | `runApp(const MyApp())` |
| Material app shell | `MaterialApp(theme: ThemeData(colorSchemeSeed: c), home: const HomePage())` |
| Page scaffold | `Scaffold(appBar: AppBar(title: const Text('Title')), body: ...)` |
| Padding | `Padding(padding: const EdgeInsets.all(16), child: ...)` |
| Horizontal layout with gaps | `Row(spacing: 8, children: [...])` |
| Fill leftover space | `Expanded(child: ...)` |
| Overlap | `Stack(children: [base, Positioned(top: 0, right: 0, child: badge)])` |
| Lazy list | `ListView.builder(itemCount: n, itemBuilder: (context, i) => ...)` |
| Adapt to slot size | `LayoutBuilder(builder: (context, constraints) => ...)` |
| Screen width | `MediaQuery.sizeOf(context).width` |
| Theme colours | `Theme.of(context).colorScheme.primary` |
| Local state change | `setState(() => _count++)` |
| Safe after await | `if (!mounted) return;` / `if (!context.mounted) return;` |
| Keep state with data | `ValueKey(item.id)` |
| Rebuild from a notifier | `ListenableBuilder(listenable: c, builder: (context, _) => ...)` |
| Single value notifier | `ValueNotifier<int>(0)` + `ValueListenableBuilder` |
| Expose shared state | `class Scope extends InheritedNotifier<C> { ... }` |
| Run after the frame | `WidgetsBinding.instance.addPostFrameCallback((_) { ... })` |

## 📚 Resources

- [Flutter documentation](https://docs.flutter.dev)
- [Flutter API reference](https://api.flutter.dev)
- [Flutter release notes](https://docs.flutter.dev/release/release-notes)
- [Flutter breaking changes and migration guides](https://docs.flutter.dev/release/breaking-changes)
- [Flutter source repository](https://github.com/flutter/flutter)
- [Flutter blog](https://blog.flutter.dev)
- [Dart language documentation](https://dart.dev/language)
- [Dart language evolution and versions](https://dart.dev/resources/language/evolution)
- [pub.dev, the Dart package repository](https://pub.dev)
- [Flutter DevTools documentation](https://docs.flutter.dev/tools/devtools)

## 🤝 Contributing

Contributions are welcome. Read the [contributing guide](https://github.com/TheLearningHubOrg/.github/blob/main/CONTRIBUTING.md) and the [code of conduct](https://github.com/TheLearningHubOrg/.github/blob/main/CODE_OF_CONDUCT.md) before you open a pull request. Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/), which drive the automated changelog.

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev) and [Dart](https://dart.dev) and their maintainers
- [flutter_lints](https://pub.dev/packages/flutter_lints) for the lint set the starter uses
- [subosito/flutter-action](https://github.com/subosito/flutter-action) for installing Flutter in CI
- [Cirrus Labs Flutter images](https://github.com/cirruslabs/docker-images-flutter) for the Docker build stage
- [nginx](https://nginx.org) for serving the web build

## 🌐 Connect with me

- [Twitter](https://twitter.com/manthan_ank)
- [LinkedIn](https://www.linkedin.com/in/manthanank)
- [Facebook](https://www.facebook.com/manthanank/)
- [Instagram](https://www.instagram.com/manthan_ank/)
- [YouTube](https://www.youtube.com/@manthanank)
- [GitHub](https://github.com/manthanank)

## ☕ Support

If you like this learning repository and find it useful, consider buying me a coffee or sponsoring me through GitHub Sponsors. Your support helps me keep these guides up to date. Thank you!

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-donate-FFDD00?logo=buymeacoffee&logoColor=000)](https://www.buymeacoffee.com/manthanank)

[![Sponsor Me](https://img.shields.io/badge/Sponsor-GitHub-green?logo=github)](https://github.com/sponsors/manthanank)

---

Show your support by 🌟 the repository.
