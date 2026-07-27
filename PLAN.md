# Firefly III Flutter Client — MVP Plan

## Motivation

Wanted a modern, cross-platform (iOS/Android/web/desktop from one codebase) frontend for
Firefly III, mainly for fast day-to-day transaction capture on mobile. Firefly's own
frontend is server-rendered PHP/Blade — there's no path to "contribute Flutter into it,"
so this is a standalone client against Firefly's REST API, not an upstream contribution.
Not mutually exclusive with going upstream later for unrelated web-UI improvements, and
nothing stops this from being open-sourced down the line if it turns out well (in the
spirit of unofficial-but-widely-used clients for other self-hosted apps).

## Decision: standalone app, not a Firefly III contribution

Firefly's official frontend and a Flutter cross-platform client are different goals dressed
up as one choice. Contributing upstream gets "a better web UI for everyone" but never
produces a cross-platform mobile app. Building standalone against the REST API is the only
path that actually delivers what was wanted.

## Backend

No new backend needed — Firefly III already exposes a comprehensive, well-documented REST
API (`/api/v1/...`) covering accounts, transactions (incl. splits/transfers), categories,
tags, bills, rules, budgets, and insight/reporting endpoints. Auth is via Personal Access
Token (Bearer header) or OAuth2 client. This client is a pure API consumer.

## MVP feature list (~6-7 screens)

1. **Setup/auth** — Firefly instance URL + Personal Access Token, stored in secure storage
   (e.g. `flutter_secure_storage`), with a connection test on save.
2. **Dashboard** — asset accounts list with live balances, pull-to-refresh, total net worth.
3. **Transaction list** — reverse-chronological, grouped by date, infinite scroll (API is
   already paginated). Filters: date range, account, category, tag, merchant text search.
4. **Quick-add transaction** — the actual point of this app over the web UI. Minimal form:
   amount, account, type (withdrawal/deposit/transfer — transfer just swaps the merchant
   field for a destination-account picker), date (defaults today), description, searchable
   single-select category picker, searchable multi-select tag picker with create-on-the-fly,
   merchant/payee autocomplete against existing expense/revenue accounts.
5. **Transaction detail/edit** — view, edit, delete an existing transaction.
6. **Spending reports** — pie chart by category, pie chart by tag, a bar list with actual
   amounts per category/tag, income-vs-expense summary, all for a selectable date range.
   (Mobile-native equivalent of the Grafana dashboard built earlier for the same instance.)
7. **Account detail** — transactions scoped to one account + a running balance chart
   (Firefly already exposes this via its balance-chart endpoint).

## Explicitly out of scope for v1

Leave these to the Firefly web UI: bills/subscriptions management, rules engine, budgets,
CSV import/bank sync, attachments, piggy banks, recurring transactions, multi-currency /
foreign-amount handling, admin settings.

## Stretch goals (post-MVP, not v1)

- Split transactions
- Offline queue (create while offline, sync on reconnect)
- Share-sheet quick-add (e.g. share a receipt photo into the app)
- Bill due-date push notifications

## Suggested tech choices (not yet decided in detail)

- State management: Riverpod or Bloc
- Charting: `fl_chart` or Syncfusion Flutter Charts (for the category/tag pie + bar views)
- Local cache/offline: `drift` (SQLite) if offline queue is pursued
- API client: typed Dio-based client wrapping Firefly's OpenAPI-documented v1 endpoints

## Next steps

- Scaffold Flutter project structure (folders, state management choice, API client layer)
- Confirm exact Firefly instance URL / PAT scopes needed for the client
