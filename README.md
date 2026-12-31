# Amberfly

Unofficial, offline-first Android client for [Firefly III](https://www.firefly-iii.org/), built with Flutter.

[![CI](https://github.com/landxcape/amberfly/actions/workflows/ci.yml/badge.svg)](https://github.com/landxcape/amberfly/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/landxcape/amberfly)](https://github.com/landxcape/amberfly/releases/latest)
[![License: AGPL-3.0](https://img.shields.io/badge/License-AGPL--3.0-blue.svg)](LICENSE)
[![Firefly III API](https://img.shields.io/badge/Firefly%20III%20API-v6.7.8%2B-orange)](https://api-docs.firefly-iii.org/)

> **Disclaimer:** Amberfly is an independent open-source project and is not affiliated with, sponsored by, or endorsed by Firefly III.

## Screenshots

| Records | Analysis | Accounts | Editor | Theme Studio |
| :---: | :---: | :---: | :---: | :---: |
| ![Records](screenshots/records.png) | ![Analysis](screenshots/analysis.png) | ![Accounts](screenshots/accounts.png) | ![Editor](screenshots/editor.png) | ![Theme Studio](screenshots/theme_studio.png) |

## Install

Grab the latest signed APK from [GitHub Releases](https://github.com/landxcape/amberfly/releases/latest):

- **`arm64-v8a`**: recommended for almost all modern Android phones.
- **`armeabi-v7a` / `x86_64` / `universal`**: older devices, emulators, or fallback.
- Verify downloads with the included `SHA256SUMS.txt` or GitHub build provenance (`gh attestation verify <apk> --repo landxcape/amberfly`).

For automatic updates without Google Play, add `https://github.com/landxcape/amberfly` in [Obtainium](https://github.com/ImranR98/Obtainium).

> **Switching between GitHub APK and Google Play:** These builds use different signing keys, so Android cannot upgrade one over the other in place. Before uninstalling to switch, **export a JSON snapshot backup** (**More → Backup & CSV**) or confirm all offline changes are synced to your Firefly III server so you don't lose local data.

> **Note:** Android 7.0+ (API 24) only for now. Works standalone offline, or syncs with a running [Firefly III](https://www.firefly-iii.org/) instance (`v6.7.8+`) via a Personal Access Token.

## Features

- **Offline-first Records & Search:** Browse, filter, and search transactions locally (`Category`, `Budget`, `Unbudgeted`, `Tag`, `Type`, `Pending`), with cursor pagination, category-first rows, and quick-jump date navigation.
- **Analysis & Budgeting:** Local cashflow summaries, compact period selector (`1D`, `1W`, `1M`, `3M`, `6M`, `1Y`, `YTD`, `All`), budget/category pace bars with a `Today` pace marker, month-end spending projection, category donut chart, and 30-day Net Worth sparkline.
- **Accounts & Piggy Banks:** View native Firefly III account types (`asset`, `liability`, `expense`, `revenue`), net-worth summary, linked liability/escrow pairs, piggy banks, transaction detail sheet, and asset-only balance reconciliation.
- **Fast Transaction Editor:** Income, Expense, and Transfer tabs, multi-split withdrawals, reconciled edit protection, notes, foreign currency input, piggy bank linking on transfers, attachment uploads, smart defaults from recent entries, and wrapped scrollable chips.
- **Polish & Privacy:** Liquid glass navigation chrome, 20-preset pastel Theme Studio, smooth light/dark theme switching, custom category icons, quick-add button, and shake-to-hide balances.
- **Sync, Backup & Import:** Offline outbox sync across Firefly III resources, multi-currency configurable CSV import (`Standard Firefly`, `Money Manager`, custom column mapping and rules — see the [CSV import config guide](doc/csv-import.md)), CSV export, and JSON snapshot backup/restore.

## Connecting to Firefly III

Amberfly communicates directly with your own Firefly III instance via `/api/v1` using a **Personal Access Token** (**Options → Profile → OAuth → Personal Access Tokens** in Firefly III). No third-party backend or telemetry server is used. Need a server first? Follow the official [Firefly III installation guide](https://docs.firefly-iii.org/how-to/firefly-iii/installation/).

- **Recommended:** Expose Firefly III over **HTTPS** (for example via [Tailscale Serve](https://tailscale.com/kb/1242/tailscale-serve) or a reverse proxy such as Caddy, Nginx, or Traefik).
- **Trusted local networks:** You can enable **Allow insecure HTTP** in **More → Firefly III Connection** for private LAN testing. Leave it off on untrusted networks.
- **Security:** Your server URL and token are stored locally using `flutter_secure_storage` (Android Keystore).

## Building from Source

### Prerequisites

- Flutter SDK `>=3.50.0` (Dart `>=3.14.3`)
- Android SDK (API 37)
- JDK 17+

### Commands

```bash
# Install dependencies
flutter pub get

# Generate Drift, Freezed, JSON, and Retrofit code
dart run build_runner build

# Run on a connected Android device or emulator
flutter run

# Build a release APK
flutter build apk --release
```

Output APK: `build/app/outputs/flutter-apk/app-release.apk`. Without `android/key.properties`, release builds fall back to debug signing for local testing.

### Verification

```bash
flutter analyze
flutter test --reporter compact
```

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for setup details, commit conventions, and PR guidelines, and follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Security & Privacy

To report a vulnerability privately, see [SECURITY.md](SECURITY.md). For details on local storage and network requests, see [PRIVACY.md](PRIVACY.md).

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for release history and notable changes.

## License

Licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for full terms.
