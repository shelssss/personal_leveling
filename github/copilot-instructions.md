# GitHub Copilot Instructions — Personal Leveling (Offline Planner)

This document instructs GitHub Copilot how to generate consistent, maintainable, and design-compliant Flutter code for the Personal Leveling offline planner app.

## Project Overview

- Purpose: Mobile-first, offline-first planner for organizing life into categories (Health, Finance, Exercise, Work, Study, Travel, Music and custom categories).
- Key UI: greeting, horizontal row of circular category buttons, Create category flow, and a vertical list of summary cards per category.
- Visual style: modern dark mode, minimalist layout, rounded corners, subtle shadows, clean spacing.

## Architecture

- Follow a clean modular architecture with separation of concerns:
  - `core/` — app-level constants, theme, utilities
  - `models/` — pure data classes (immutable where possible)
  - `services/` — persistence, business rules, domain logic
  - `screens/` — thin widgets that compose UI and connect view models/services
  - `widgets/` — reusable UI components only

- UI widgets must not contain business logic. Services or view models handle data and logic.
- Keep screens small and readable: each screen composes small widgets and delegates logic.

## UI Design Guidelines

- Theme (dark mode):
  - Primary background: `#1E1E1E`
  - Card background: `#2C2C2C`
  - Text primary: white
  - Text secondary: white70 (e.g., `Colors.white70`)
- General
  - Rounded corners (12–16dp) on cards and buttons
  - Minimalist spacing; use consistent vertical rhythm (8/16/24)
  - Accent color per category for icons, left card border, and small highlights
  - Subtle elevation/shadow for cards (low blur, low opacity)

## Component Structure (recommended file locations)

- `lib/core/theme.dart` — theme constants, color palette, text styles
- `lib/models/category.dart` — `Category` model (id, label, iconCode, colorHex)
- `lib/services/storage_service.dart` — offline persistence (Hive/SQLite adapter)
- `lib/screens/homepage.dart` — home screen composition
- `lib/widgets/circle_button.dart` — `CircleButton` widget
- `lib/widgets/summary_card.dart` — `SummaryCard` widget
- `lib/widgets/add_category_dialog.dart` — `AddCategoryDialog` modal

When Copilot generates a widget, prefer placing it under `widgets/`. When generating a screen, place it under `screens/`.

## Important Reusable Widgets (APIs and expectations)

- CircleButton (widgets/circle_button.dart)

  - Purpose: circular icon with label below; used in horizontal category scroller.
  - Preferred signature:

```dart
class CircleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  const CircleButton({required this.icon, required this.label, required this.color, this.onTap, Key? key}) : super(key: key);
}
```

  - Visual: 64–72dp circle, centered icon, small label below, accessible tap area.
  - Use `const` constructors where possible.

- SummaryCard (widgets/summary_card.dart)

  - Purpose: rectangular card with left color border, title, and short description.
  - Preferred signature:

```dart
class SummaryCard extends StatelessWidget {
  final Color accentColor;
  final String title;
  final String description;
  const SummaryCard({required this.accentColor, required this.title, required this.description, Key? key}) : super(key: key);
}
```

  - Visual: card background `#2C2C2C`, left border 4dp with `accentColor`, rounded corners, title in `accentColor`, description in `white70`.

- AddCategoryDialog (widgets/add_category_dialog.dart)

  - Purpose: modal dialog to create a category; choose icon, color, and label.
  - Fields: label text input, icon picker (grid), color picker (preset color swatches), Add button.
  - Behavior: validate non-empty label; return a `Category` object on submit.

## Coding Standards & Rules for Copilot

- Prefer `StatelessWidget` and `const` constructors; use `StatefulWidget` only when UI state is required locally.
- Keep widgets small: aim for <200 lines per widget file.
- Single responsibility: one widget = one visual responsibility.
- Avoid embedding business logic in widgets — move to `services/` or view models.
- Name classes and files clearly: `SummaryCard` -> `summary_card.dart`; `HomePage` -> `homepage.dart`.
- Use clear variable names: `category`, `accentColor`, `onTap`, `title`, `description`.
- Prefer composition over deep nested widget trees. Break complex layouts into private helper widgets (e.g., `_CategoryScroller`).
- Use `const` for static widgets and `final` for fields.
- Keep build methods simple: return composed widgets instead of long inline structures.

Linting, formatting, and style

- Follow Flutter/Dart best practices: `flutter format`, `dart analyze`.
- Add `prefer_const_constructors`, `prefer_final_fields` where appropriate.

## State Management & Offline

- Initial implementations may use `StatefulWidget` for local state, but code should be structured so replacing with `Provider`, `Riverpod`, or `Bloc` is straightforward.
- Services should expose pure methods for persistence and business operations.
- Persistence adapters (Hive or SQLite) should be behind a `StorageService` interface; Copilot should scaffold an interface and a Hive/SQLite implementation stub.

Example service interface (storage):

```dart
abstract class StorageService {
  Future<List<Category>> loadCategories();
  Future<void> saveCategory(Category c);
  Future<void> deleteCategory(String id);
}
```

## UI Generation Guidelines (how Copilot should produce UI code)

- Use `core/theme.dart` constants for colors, spacing, and text styles.
- For lists: use `ListView.separated` or `ListView.builder` with consistent paddings.
- For the category scroller: use `SingleChildScrollView(scrollDirection: Axis.horizontal)` with `Row` of `CircleButton`s.
- Dialogs: use `showDialog` with a `Dialog` or `AlertDialog` that composes `AddCategoryDialog`.
- Accessibility: ensure tappable areas are at least 48x48dp and add semantic labels for icons.

## Sample layout (home screen composition guidance)

- Scaffold (background `#1E1E1E`)
- SafeArea -> Column:
  - Greeting row (welcome text)
  - Horizontal category scroller (`CircleButton`s + Create button)
  - Expanded ListView of `SummaryCard`s

Keep the home screen file tidy: delegate scroller and list items to widgets in `widgets/`.

## Future Expansion (architectural notes Copilot should respect)

- Tasks inside categories: models and services should accommodate tasks linked by category id.
- Reminders: service-level scheduling API (platform channels or local notifications) can be added.
- Category editing & deletion: UI flows should reuse `AddCategoryDialog` for edit mode.
- Statistics dashboard and daily planner view: design as separate screens under `screens/` and expose data through services.

## Testing & Documentation

- Generate small widget tests for `CircleButton` and `SummaryCard`.
- Services should have unit tests for persistence behavior (use mock adapters).

## Commit & PR Guidance for Copilot-generated code

- Small focused commits with meaningful messages: `feat(ui): add SummaryCard widget`.
- Each PR should include screenshots for UI work and a brief description of architectural changes.

---

Copying rules for Copilot: when generating new code, prioritize placing the code into the recommended folders, using the naming conventions above, and importing theme constants from `lib/core/theme.dart`. Always prefer reusable small widgets and push logic into `services/` or view models so the UI remains declarative and testable.

If asked to scaffold quickly: generate models first, then services stubs, then widgets, and finally wire a simple `homepage.dart` that composes the pieces with in-memory storage (so it runs immediately offline).
