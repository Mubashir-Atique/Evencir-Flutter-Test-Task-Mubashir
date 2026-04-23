# mubashir_test_task_flutter

A fitness app — track workouts (Plan) and moods (Mood) with a weekly schedule & insights on Home.

---

## 1. Dependencies Used & Why

**Dependencies**
- `flutter_riverpod` — reactive state management.
- `hooks_riverpod` — Riverpod + hooks integration for concise widgets.
- `flutter_hooks` — hooks API (`useState`, `useEffect`, etc.).
- `riverpod_annotation` — annotations for code-gen providers (`@riverpod`).
- `flutter_svg` — render SVG icons across the app.
- `freezed_annotation` — annotations for immutable state classes.
- `intl` — date formatting (e.g. `EEEE, d MMM yyyy`).
- `http` — REST calls (weather API on Home).

**Dev dependencies**
- `flutter_lints` — recommended lint rules to keep code clean.
- `build_runner` — runs the code generators below.
- `freezed` — generates immutable data classes + `copyWith`.
- `riverpod_generator` — generates type-safe providers from `@riverpod`.

---

## 2. Project Structure

```
lib/
 ├── main.dart          # Entry point (ProviderScope + SizerBuilder)
 ├── core/              # App-wide primitives (theme, colors, assets, AppSizer)
 ├── shared/            # Reusable widgets (AppText, etc.)
 └── features/          # Feature modules
     ├── home/          # Dashboard, week strip, weather, insights
     ├── plan/          # Draggable weekly workout planner
     ├── mood/          # Circular mood slider
     ├── profile/       # Profile screen
     └── main_dashboard/# Bottom-nav shell
```

**Each feature:**
```
feature/
 ├── data/          # models, repositories
 └── presentation/
     ├── notifiers/ # Riverpod state
     ├── pages/     # Screens
     └── widgets/   # Feature-scoped widgets
```

---

## 3. App Screenshots

[View Screenshots](https://github.com/Mubashir-Atique/Evencir-Flutter-Test-Task-Mubashir/tree/main/screenshots)

---

## 4. App Video

[Watch App Demo Video](https://drive.google.com/file/d/1WltbQ-YMxkadUXOXEcrP4p1lU1ZSSqKH/view?usp=sharing)

---

## 5. App APK

[Download APK](https://github.com/Mubashir-Atique/Evencir-Flutter-Test-Task-Mubashir/releases/download/v1.0/app-release.apk)

---

## Additional Information

- **Live Weather on Home** — The temperature shown on the Home screen is **live**, not hardcoded.
- **IP-based geolocation** → [ip-api.com](http://ip-api.com/json/) (returns city, lat, lon).
- **Current temperature** → [Open-Meteo Forecast API](https://api.open-meteo.com/v1/forecast) (free, no API key).
- Flow: `WeatherRepository` → `ip-api` for coordinates → `open-meteo` for current `temperature_2m` (°C).

---

## Getting Started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```
