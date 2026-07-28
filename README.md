# Firefly III Flutter Client

A standalone, cross-platform Flutter client for [Firefly III](https://www.firefly-iii.org/) — built for fast day-to-day transaction capture on mobile, with web/desktop from the same codebase. It's a pure REST API consumer; no changes to your Firefly instance required beyond a Personal Access Token.

## Features

- **Dashboard** — this month's spend, asset accounts with live balances, swipe an account row for a preset quick-add (expense/income), recent activity
- **Transactions** — searchable, filterable (date range, account, category, tag), infinite scroll, grouped by date
- **Quick-add / edit** — expense/income/transfer, searchable account/payee/category pickers, tag picker with create-on-the-fly, **split transactions** (multiple line items under one group)
- **Transaction detail** — full breakdown, edit, delete
- **Reports** — balance trend (trailing 12 months), income/expense/net, a Sankey diagram of income → spending, category and tag breakdowns, selectable period
- **Organize** — full CRUD for categories and tags
- **Account detail** — balance history chart + scoped transaction list (long-press an account on the dashboard)
- **Offline queue** — quick-add works offline; queued transactions sync automatically on reconnect
- **Settings** — view connected instance, disconnect

Explicitly out of scope (left to Firefly's own web UI): bills/rules/budgets, CSV import/bank sync, attachments, piggy banks, recurring transactions, multi-currency conversion, admin settings.

## Design

Visuals follow "Broadsheet" — near-black serif type on paper white (and an inverted dark theme), sharp corners, restrained cyan/magenta/gold ink accents, boxless list rows. Design tokens live in `lib/core/theme/` (`FireflyColors`, a `ThemeExtension`, plus spacing/radius/shadow constants) — widgets read colors from there rather than hardcoding hex values, so both themes stay in sync automatically.

## Tech stack

- Flutter (stable channel), targeting Android/iOS/web/macOS/Linux/Windows from one codebase
- [Riverpod](https://riverpod.dev/) for state management — hand-written providers, no codegen (`riverpod_generator` currently conflicts with this Riverpod version's own dependency constraints)
- [go_router](https://pub.dev/packages/go_router) with `StatefulShellRoute` for adaptive bottom-bar (phone) / side-rail (wide/web) navigation
- A Dart client generated from Firefly's OpenAPI spec (`dart-dio` template, `built_value` serialization), vendored at `packages/firefly_api_client/`
- `flutter_secure_storage` for the instance URL/PAT, `shared_preferences` + `connectivity_plus` for the offline queue, `fl_chart` for charts, `google_fonts` for Source Serif 4

## Getting started

```sh
flutter pub get
cp .env.example .env   # fill in your instance URL + Personal Access Token
flutter run --dart-define-from-file=.env
```

The PAT lives under Firefly's **Profile → OAuth → Personal Access Tokens**. `.env` is gitignored; the Setup screen also accepts these directly at runtime and stores them via secure storage, so `.env` is only a local dev convenience for skipping that form on every hot restart.

### Regenerating the API client

```sh
scripts/regenerate_api_client.sh          # regenerate from the vendored spec
scripts/regenerate_api_client.sh v6.7.0   # fetch a newer spec first
```

Review the diff under `packages/firefly_api_client/` before committing — the script re-applies a couple of patches for known `openapi-generator` bugs (see the script's comments).

## CI / releases

Every push/PR runs formatting, analysis, and debug builds (Android + web) via `.github/workflows/ci.yml`. Pushing a `vX.Y.Z` tag builds a release APK (arm64-v8a) and a web bundle and publishes them as GitHub release assets (`.github/workflows/release.yml`).
