# Small Games App — Requirements

## 1. Product overview

Build a lightweight collection of offline-first casual games that runs from one Flutter codebase on Android, iOS, and PC (Windows initially; macOS support is planned). The app will launch with a small set of polished games and grow in phases.

## 2. Goals

- Deliver quick, enjoyable single-device games.
- Keep the installed app size and memory use low.
- Work without an internet connection for all core gameplay.
- Reuse shared UI, audio, storage, and game patterns.
- Make it straightforward to add games and, later, ads.

## 3. Supported platforms

| Platform | Initial support | Notes |
| --- | --- | --- |
| Android | Yes | Primary mobile release target. |
| iOS | Yes | Built and released from macOS with Xcode. |
| Windows | Yes | Primary PC release target. |
| macOS | Planned | Supported by the same Flutter codebase. |

## 4. Technologies and their use

| Technology | Use in this project |
| --- | --- |
| VS Code | Primary development environment. It will be used to write code, run the app, debug issues, manage files, and run tests through the Flutter and Dart extensions. |
| Flutter | Cross-platform UI framework used to build the complete app from one codebase for Android, iOS, Windows, and later macOS. It provides the screens, menus, responsive layouts, navigation, and game boards. |
| Dart | Programming language used with Flutter. It will implement the game screens, game rules, local state, navigation, and app services. |
| Python | Optional development-support language only; it is not used inside the shipped app. It may be used later for small scripts such as resizing/optimizing image assets, validating data, or assisting build and release tasks. |
| Android Studio Android SDK | Provides the Android SDK, emulator, and build tools. Development remains in VS Code. |
| Xcode | Required only when building, testing, and publishing the iOS version from a macOS computer. |
| Git | Source-control system used to track changes, work in phases, and safely manage versions of the project. |

## 5. Scope

### Initial games

1. Tic-Tac-Toe
   - Local two-player mode.
   - Single-player mode with a basic computer opponent.
   - Winner, draw, replay, and local score tracking.
2. Rock-Paper-Scissors
   - Play against the computer.
   - Winner feedback, replay, and local score tracking.
3. Snake & Ladder
   - Local two-player mode on one device.
   - Dice roll, token movement, snakes, ladders, winner, and restart.

### App-wide features

- Home screen listing available games.
- Responsive layouts for phone and desktop screens.
- Local persistence for settings and game scores.
- Sound effects with a global sound on/off setting.
- Light, small optimized assets; avoid unnecessary third-party packages.
- No account, sign-in, server, cloud sync, or online multiplayer in the initial releases.

## 6. Functional requirements

### Navigation

- Launch directly to the home screen.
- Users can open a game, return to the home screen, restart a game, and replay after completion.
- Navigation must work with touch, mouse, and keyboard where appropriate.

### Offline behaviour

- The app and all included games must be fully playable offline after installation.
- Scores and settings must be saved locally.
- The app must not block gameplay when there is no network connection.

### Settings

- Provide sound on/off.
- Provide a way to reset locally stored scores/settings.
- Theme support is planned for a later polish phase.

### Accessibility and usability

- Use readable text, clear buttons, and sufficient color contrast.
- Do not convey essential game state by color alone.
- Support basic keyboard control on PC where practical.

## 7. Non-functional requirements

- Use Flutter and Dart with one shared codebase.
- Keep source code modular: each game is a separate feature.
- Keep game rules separate from UI screens.
- Target smooth interaction on modest Android devices and ordinary PCs.
- Prefer bundled vector/optimized raster assets and short compressed audio.
- No network dependency in phases 1–4.
- Add automated tests for game rules, especially win/draw, dice movement, snakes, and ladders.

## 8. Technical architecture

### Core principle

Each game owns its UI and pure game logic. Shared services live under `core/`; shared reusable widgets live under `shared/`.

### Key boundaries

- `features/<game>/logic`: rules and state transitions, testable without Flutter widgets.
- `features/<game>/presentation`: screens and game-specific widgets.
- `features/<game>/<game_name>_logic.md`: plain-language game specification. It defines the rules, game states, valid/invalid moves, win/draw conditions, and restart behaviour before or alongside the Dart implementation.
- `core/storage`: local settings and score persistence.
- `core/audio`: sound abstraction and implementation.
- `core/ads`: an ad abstraction only; no ad SDK in the first releases.
- `shared`: shared UI components, theme, and utilities.

### Game change workflow

For every game, update its `<game_name>_logic.md` specification first when a game rule changes. Then update the matching Dart files in `logic/` and their tests so the code and automated checks implement the documented rule.

## 9. Delivery phases

### Phase 1 — Project foundation

- Create Flutter project and this folder structure.
- Build a responsive home screen and navigation shell.
- Add app theme, local-storage foundation, and placeholder game cards.
- Define test setup and coding conventions.

### Phase 2 — Tic-Tac-Toe

- Implement local two-player and basic computer-opponent modes.
- Add winner/draw detection, replay, and local score saving.
- Unit-test the game logic.

### Phase 3 — Rock-Paper-Scissors and Snake & Ladder

- Implement both games with their core rules, replay flow, and local scores.
- Add touch and desktop-friendly interaction.
- Unit-test each game’s rules.

### Phase 4 — Polish and release readiness

- Add optimized assets and optional sound effects.
- Add settings, score reset, responsive refinements, accessibility pass, and release testing.
- Produce Android, iOS, and Windows builds.

### Phase 5 — Monetization (later)

- Add an `AdsService` implementation for Android and iOS only.
- Use Google AdMob after configuring privacy disclosures, consent, and store requirements.
- Do not show ads during active gameplay; consider banners on menus and rewarded/interstitial ads only at natural breaks.
- Keep PC builds ad-free unless a separate desktop approach is chosen.

## 10. Out of scope for the first release

- Online multiplayer or matchmaking.
- User accounts, login, cloud saves, or social features.
- Remote configuration, analytics, notifications, and backend services.
- In-app purchases.
- Ads and ad SDKs.

## 11. Acceptance criteria for the first release

- The home screen opens and each included game is playable offline.
- Tic-Tac-Toe, Rock-Paper-Scissors, and Snake & Ladder correctly determine a winner or draw when applicable.
- Settings and scores remain after closing and reopening the app.
- Core navigation and game interactions work on Android and Windows.
- The project has passing logic tests for all game-rule modules.
- No ads, authentication, or network request is required to play.
