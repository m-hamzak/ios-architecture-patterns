<h1 align="center">iOS Architecture Patterns</h1>

<p align="center">
  <a href="https://swift.org"><img src="https://img.shields.io/badge/Swift-5.9-F54A2A?style=flat&logo=swift&logoColor=white"/></a>
  <a href="https://developer.apple.com/ios/"><img src="https://img.shields.io/badge/iOS-15%2B-lightgrey?style=flat&logo=apple&logoColor=white"/></a>
  <img src="https://img.shields.io/badge/Patterns-MVVM%20%7C%20VIPER%20%7C%20Clean-6A0DAD?style=flat"/>
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat"/>
</p>

<p align="center">
  The same feature — a <strong>User List</strong> — implemented three ways: MVVM, VIPER, and Clean Architecture.<br/>
  A practical side-by-side comparison to understand when and why to use each pattern.
</p>

---

## Why this repo?

Architecture is one of the most debated topics in iOS development. Most resources explain patterns in theory. This repo shows them **in practice** — same feature, same API, three different structures — so you can see the real trade-offs.

---

## Patterns covered

### MVVM — Model View ViewModel
Best for: SwiftUI apps, reactive data binding, moderate complexity.

```
MVVM/
├── Models/         → Data structs (User)
├── Services/       → Network layer (UserService + protocol)
├── ViewModels/     → Business logic + state (@Published, async/await)
├── Views/          → SwiftUI views, observe ViewModel
└── UIKit/
    ├── UserListUIKitViewModel.swift      → Closure-based bindings (no SwiftUI)
    └── UserListUIKitViewController.swift → UITableView, binds via closures
```

Two binding styles, same pattern:
- **SwiftUI**: ViewModel exposes `@Published` state; View reacts via `@StateObject`
- **UIKit**: ViewModel exposes closure callbacks (`onUsersUpdated`, `onLoadingChanged`, `onError`); ViewController assigns them in `bindViewModel()`

The ViewModel logic doesn't change — only the binding mechanism does.

---

### VIPER — View Interactor Presenter Entity Router
Best for: UIKit apps, large teams, strict separation of concerns, testability.

```
VIPER/
├── Entity/         → Plain data model (UserEntity)
├── Protocols/      → All VIPER contracts in one place
├── View/           → UIViewController — passive, delegates everything
├── Interactor/     → Business logic + data fetching
├── Presenter/      → Formats data, connects View ↔ Interactor
└── Router/         → Navigation + module assembly
```

Every component has a single responsibility defined by a protocol. Highly testable — mock any layer independently. More boilerplate than MVVM, but scales well across large teams.

**Why no SwiftUI version of VIPER?** This is intentional, not an oversight. Two reasons:

1. **The Router doesn't fit.** VIPER's Router uses `UINavigationController`, `present()`, and `UIViewController` references. SwiftUI's navigation is declarative (`NavigationStack`, `.navigationDestination`) — there's no clean mapping.
2. **The Presenter collapses into MVVM.** If you replace the UIViewController with a SwiftUI View, the Presenter ends up just pushing state into a ViewModel via `@Published`. You've rebuilt MVVM with extra layers and no benefit.

If you're on SwiftUI and need strict separation, use **Clean Architecture** instead — it gives you the same testability without the UIKit dependency.

---

### Clean Architecture
Best for: Large, long-lived apps. Domain logic must be framework-independent.

```
CleanArchitecture/
├── Domain/
│   ├── Entities/           → Pure Swift models (no Codable, no UIKit)
│   ├── UseCases/           → Business rules (FetchUsersUseCase)
│   └── Repositories/       → Protocol only — no implementation
├── Data/
│   ├── Network/            → DTO models + API calls
│   └── Repositories/       → Implements Domain protocol, maps DTOs
└── Presentation/
    ├── ViewModels/         → Depends on Use Case only (SwiftUI — @Published)
    ├── Views/              → SwiftUI views
    └── UIKit/
        ├── UserListCleanUIKitViewModel.swift      → Depends on Use Case only (closure-based)
        └── UserListCleanUIKitViewController.swift → UITableView, binds via closures
```

The Domain layer is completely isolated — no UIKit, no Codable, no framework dependencies. Both the SwiftUI and UIKit ViewModels depend **only on the Use Case** — the Clean Architecture guarantee holds regardless of UI framework. The most scalable pattern, but carries the highest initial setup cost.

---

## Pattern comparison

| | MVVM | VIPER | Clean Architecture |
|---|---|---|---|
| Complexity | Low–Medium | High | High |
| Boilerplate | Low | High | Medium–High |
| Testability | Good | Excellent | Excellent |
| SwiftUI support | ✅ | ✗ (by design) | ✅ |
| UIKit support | ✅ | ✅ | ✅ |
| Team size | Solo–Small | Large | Any |
| Learning curve | Low | High | Medium–High |
| Separation of concerns | Good | Excellent | Excellent |

---

## Key design decisions

**Why the same feature across all patterns?**
Comparing architecture patterns is only meaningful when the problem is identical. `UserList` — fetch from an API, show a list, handle loading and error states — is complex enough to reveal the differences but simple enough to follow clearly.

**Why `async/await` throughout?**
Completion handlers and Combine work, but `async/await` is the modern Swift standard and makes the data flow in each pattern much easier to read.

**Why protocols everywhere?**
Dependency inversion is what makes all three patterns testable. Every dependency is injected as a protocol — swap in a mock for unit tests without touching production code.

---

## Running the examples

Each pattern is a standalone folder of `.swift` files. To run:

1. Create a new Xcode project (iOS, SwiftUI or UIKit depending on the pattern)
2. Set bundle identifier to `com.m-hamzak.ios-architecture-patterns`
3. Drag the pattern folder into your Xcode project
4. Set the appropriate entry point:
   - MVVM SwiftUI → `UserListView`
   - MVVM UIKit → `UserListUIKitViewController()`
   - VIPER → `UserListRouter.createModule()`
   - Clean Architecture SwiftUI → `UserListView`
   - Clean Architecture UIKit → `UserListCleanUIKitViewController()`

---

## Author

**Muhammad Hamza Khalid** — Senior Mobile Engineer · iOS · Swift · SwiftUI

[GitHub](https://github.com/m-hamzak) · [LinkedIn](https://linkedin.com/in/m-hamzak) · [Medium](https://medium.com/@m-hamzak)
