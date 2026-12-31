# Contributing to Amberfly

Thank you for helping improve Amberfly!

## Before You Start

- Search existing [issues](https://github.com/landxcape/amberfly/issues) and pull requests to avoid duplicate work.
- For large changes or new features, open an issue first to discuss the approach.
- Please follow our [Code of Conduct](CODE_OF_CONDUCT.md).
- For security vulnerabilities, do **not** open a public issue — see [SECURITY.md](SECURITY.md).

## Development Setup

### Prerequisites

- Flutter SDK `>=3.50.0` (Dart `>=3.14.3`)
- Android SDK (API 37)
- JDK 17+

### Local Workflow

```bash
flutter pub get
dart run build_runner build
flutter analyze
flutter test --reporter compact
```

> Release signing uses a gitignored `android/key.properties` file. When absent, local `release` builds automatically fall back to debug signing.

## Code Standards

Enforced by `analysis_options.yaml`:

- `strict-casts`, `strict-inference`, `strict-raw-types` enabled
- `prefer_single_quotes: true`
- `require_trailing_commas: true`
- `always_use_package_imports: true`
- Formatter `page_width: 150`
- State management: BLoC (`flutter_bloc`, no Cubit)
- Do **not** use `--dart-define` or `String.fromEnvironment` for runtime config
- Do **not** commit personal server URLs, tokens, account names, keystores, or `key.properties`
- Do **not** hand-edit generated files (`*.g.dart`, `*.freezed.dart`)

## Commit Messages

This repository follows [Conventional Commits v1.0.0](https://www.conventionalcommits.org/):

```text
<type>(<scope>): <imperative summary>
```

- Keep the subject concise (ideally ≤ 50–72 characters), lowercase, no trailing period.
- Add `!` after `<type>` / `(<scope>)` and a `BREAKING CHANGE:` footer for breaking changes.

### Types

- `feat`: new user-facing feature
- `fix`: bug fix
- `perf`: performance improvement
- `refactor`: code change with no behavior change
- `docs`: documentation only
- `test`: adding or updating tests
- `build`: build system or dependency changes
- `ci`: CI/CD workflow changes
- `chore`: maintenance tasks

### Common Scopes

`records`, `analysis`, `accounts`, `categories`, `editor`, `sync`, `import`, `backup`, `more`, `settings`, `theme`, `android`, `ci`, `docs`

### Examples

```text
feat(editor): link piggy banks on transfers
fix(sync): retry failed attachment uploads
ci: build signed apk on version tags
docs: update changelog for v0.3.1
```

## Pull Request Checklist

- Keep PRs focused and atomic.
- Add or update unit/widget tests for behavior changes.
- Re-run `dart run build_runner build` if you changed Drift, Freezed, JSON, or Retrofit annotations.
- Ensure `flutter analyze` and `flutter test --reporter compact` pass locally.
- Add a concise entry under `## [Unreleased]` in `CHANGELOG.md` for user-visible changes.
