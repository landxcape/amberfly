# Changelog

All notable changes to Amberfly are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.3.9-rc.1] - 2026-12-31

### Changed
- Pre-release to verify the updated CI/CD pipeline (`c5554ca`): shared Flutter composite action, `gradle/actions/setup-gradle@v6`, `--no-pub` builds, and SLSA build provenance attestation.

## [0.3.8] - 2026-12-31

### Added
- Redesigned **More** tab into 4 clear groups with live sync refresh, flush `36dp` icon badges, and improved accessibility semantics (`MergeSemantics`); removed duplicate HTTP/`Last synced` metadata.
- **AccountDetails** now opens `RecordDetailSheet` when tapping a transaction.
- Privacy balance masking and tag suggestions in **Search**.
- `showFloatingGrainSheet<T>()` shared helper for consistent floating glass/grain modal sheets.

### Changed
- Smooth 120fps light/dark theme switching via cached `ThemeData`, GPU `RawImage` crossfade, zero theme animation duration, distinct streams, synced `SystemUiOverlayStyle`, optimistic settings updates, and `'dark'` default parity.
- Polished 2×2 `BackupSummaryCard`, **Connection**, and **Sync Queue** screens.

### Fixed
- Firefly III `v6.7.23` validation parity across core models, transaction editor, and offline sync: text/amount/account-type limits, split `group_title` and sibling preservation, reconciled lock and forbidden-key omission, attachment `localId -> journalId` remapping with 0-byte/numeric guards, offline category update sync, and asset-only reconciliation.
- Multi-currency CSV import decimal/symbol parsing and Firefly III row validation.
- WCAG `*Text` contrast on `SyncStatusPill`, dock-cleared `SnackBar` margins, and modal top safe-area/scroll behavior.

## [0.3.7] - 2026-12-31

### Fixed
- Wrapped the **Check for updates** bottom sheet in `FloatingGrainSheet` so it renders with the app's floating glass/grain surface and drag handle instead of a transparent background.

## [0.3.6] - 2026-12-31

### Added
- Google Play In-App Updates API (`app-update-ktx:2.1.0`) for AAB builds, with automatic `distribution_channel` resource split (`play` for AAB, `github` for APK).
- APK builds offer both **Check on Google Play** and **Check on GitHub** when tapping **Check for updates**; Play builds check Google Play only.
- **Rate on Google Play** row in **Settings** and **More**.

### Changed
- Disabled Android Auto Backup (`android:allowBackup="false"`) so Keystore-backed credentials are not restored in an unreadable state across devices.
- Updated `PRIVACY.md` to cover both Google Play and GitHub Releases distributions.
- Added a backup warning in `README.md` for users switching between GitHub APK and Google Play builds.

## [0.3.5] - 2026-12-30

### Fixed
- **Settings** now reads the installed app version dynamically from Android `PackageManager` (`getAppVersion`) instead of a hardcoded constant, preventing stale version labels on future releases.
- Shared `AppConstants.systemChannelName` between `SettingsLocalDataSourceImpl` and `AppUpdateRemoteDataSourceImpl`.

## [0.3.4] - 2026-12-30

### Added
- Full GUI + JSON parity for **CSV Importer Config**: collapsible sections for **Columns** (`Source & Destination` vs `Single Account` + delimiter and all optional columns), **Dates, types & defaults** (`date_format` dropdown, `type_mapping`, empty category values, default counterparties), **Reconciliation & aliases** (`reconciliation_categories` and all 3 alias maps), and ordered **Conditional rules** (`CsvRuleEditorSheet` with add/edit/delete/reorder).
- **Load sample CSV** header auto-detection with tappable chips to assign headers directly to any column.
- **Copy template** (full JSON with every supported key) and **Export .json** (via system share sheet) in JSON mode, plus **Configure** shortcut action on `Missing required CSV column` import errors.
- Strict JSON validation (`strict: true`) on user edits, imported `.json`, and JSON-to-Guided mode switches (rejects unknown keys, unsupported `date_format`, and invalid transaction types without losing previous config), while keeping lenient loading for existing stored configs.
- Public JSON schema reference in `doc/csv-import.md`.

### Fixed
- Pressing Back from a non-first home tab (`Analysis`, `Accounts`, `More`) now returns to **Records** instead of exiting the app; pressing Back on **Records** exits normally.
- Confirmation dialog before preset switches or **Reset** overwrite custom mappings, aliases, or rules.
- Added transparent `Material` ancestor inside `CsvConfigSheet` and `CsvRuleEditorSheet` to fix `ListTile` / `ExpansionTile` rendering assertions inside `FloatingGrainSheet`.

## [0.3.3] - 2026-12-30

### Added
- Manual **Check for updates** row in **More** and **Settings** that checks GitHub Releases on tap using an isolated `Dio` client (never sends Firefly III credentials to GitHub) and redirects to the release download page over HTTPS.
- Android `system` method channel for `openUrl` (HTTPS-only) and reading the installed `versionName` from `PackageManager`.
- **Install** section in `README.md` with GitHub Releases guidance, `SHA256SUMS.txt` verification note, and Obtainium setup.

### Changed
- Disabled haptic feedback on bottom navigation dock switches.
- Upgraded `dio` (`5.12.0`) and `refract_glass` (`0.1.2`).

## [0.3.2] - 2026-12-29

### Added
- Offline-first Android client for Firefly III OpenAPI `v6.7.8+` built with Flutter (`3.50.4`) and Drift SQLite caching (`schemaVersion => 8`).
- Swipeable shell (`Records`, `Analysis`, `Accounts`, `More`) with cursor pagination, quick-jump date pill, and deep-linked Search filters.
- Offline Analysis tab with compact period-mode selector (`1D`, `1W`, `1M`, `3M`, `6M`, `1Y`, `YTD`, `All`), budget/category pace bars with `Today` pace tick, Empirical Bayes month-end projection, paired cashflow chart, category donut chart, and 30-day Net Worth sparkline.
- Native Firefly III account views (`asset`, `liability`, `expense`, `revenue`), piggy banks, linked liability/escrow summaries, and local balance reconciliation.
- Unified transaction editor with single-row header (`Income`, `Expense`, `Transfer`), expanded notes, wrapped scrollable chips, counterparty chips, piggy bank linking on transfers, foreign currency picker, attachment upload queueing, and smart defaults from recent entries.
- Offline outbox sync across transactions, accounts, categories, budgets, budget limits, bills, piggy banks, tags, and currencies.
- Configurable CSV importer (`Standard Firefly`, `Money Manager`, custom mapping/rules), CSV export, and JSON snapshot backup/restore.
- Refractive glass chrome powered by `refract_glass: ^0.1.1` (`RefractGlassScope`), 20-preset pastel Theme Studio, custom category icons, auto-hiding quick-add FAB, and shake-to-hide balances.
- Runtime-only configuration (server URL and Personal Access Token stored via `flutter_secure_storage`, zero `--dart-define` flags).
- Dual-build signing support: reads `android/key.properties` when present and falls back to debug signing for public contributors.
- Community documentation (`CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `CHANGELOG.md`, `.editorconfig`), GitHub issue/PR templates, Dependabot config, and README screenshots.
- GitHub Actions CI (`ci.yml`) and tag-triggered signed Release CD (`release.yml`) publishing ABI-split APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`), a universal APK, a Play Store AAB, and `SHA256SUMS.txt`.
- AGPL-3.0 `LICENSE`.

[Unreleased]: https://github.com/landxcape/amberfly/compare/v0.3.9-rc.1...HEAD
[0.3.9-rc.1]: https://github.com/landxcape/amberfly/compare/v0.3.8...v0.3.9-rc.1
[0.3.8]: https://github.com/landxcape/amberfly/compare/v0.3.7...v0.3.8
[0.3.7]: https://github.com/landxcape/amberfly/compare/v0.3.6...v0.3.7
[0.3.6]: https://github.com/landxcape/amberfly/compare/v0.3.5...v0.3.6
[0.3.5]: https://github.com/landxcape/amberfly/compare/v0.3.4...v0.3.5
[0.3.4]: https://github.com/landxcape/amberfly/compare/v0.3.3...v0.3.4
[0.3.3]: https://github.com/landxcape/amberfly/compare/v0.3.2...v0.3.3
[0.3.2]: https://github.com/landxcape/amberfly/releases/tag/v0.3.2
