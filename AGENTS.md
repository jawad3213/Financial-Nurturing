# Project Rules for Codex

## Architecture Rule (Mandatory)

For this project, all new features and refactors must follow an **MVVM structure** (Model – View – ViewModel).

- `Model`: data classes, entities, repositories, and business data logic.
- `View`: Flutter UI widgets/screens only. A View renders the state exposed by its ViewModel and forwards user actions to it.
- `ViewModel`: a `ChangeNotifier` that holds UI state, exposes it to Views, handles user actions, and calls repositories/services. It never imports Flutter widgets or uses `BuildContext`.

## Enforcement

- Do not place business/data logic directly inside Views.
- Views must not call repositories or services directly: go through a ViewModel.
- Do not mix UI rendering code into Models or ViewModels.
- Views listen to ViewModels (`ListenableBuilder` / `AnimatedBuilder`); ViewModels notify with `notifyListeners()`.
- If existing code is not MVVM, migrate touched areas toward MVVM when making changes.

## Suggested Folder Structure

Use this structure for new app code under `lib/`:

- `lib/models/`
- `lib/views/`
- `lib/view_models/`

When needed, you may add:

- `lib/services/` (API/external integrations used by models/view models)
- `lib/core/` (shared utilities, constants, theme, routing, dependency injection)

This MVVM rule has priority for all implementation decisions in this repository.
