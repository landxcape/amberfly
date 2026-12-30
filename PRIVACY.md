# Privacy Policy

Amberfly is an open-source, unofficial Android client for [Firefly III](https://www.firefly-iii.org/).

## Data Collected

Amberfly has no backend, analytics, crash reporting, advertising, or tracking.

- **Your Firefly III data** (transactions, accounts, categories, budgets, piggy banks, attachments) is stored locally on your device in an SQLite database (Drift) and synced directly between your device and the Firefly III server URL you configure.
- **Your server URL and Personal Access Token** are stored locally using `flutter_secure_storage` (Android Keystore). They are sent only to the Firefly III server URL you configure.

## Network Requests

- **Firefly III API:** Sent directly to your configured server URL over HTTPS (or HTTP only if you explicitly enable **Allow insecure HTTP**).
- **Update check (manual only):** Only when you tap **Check for updates**, Amberfly sends an unauthenticated request to GitHub (`https://api.github.com/repos/landxcape/amberfly/releases/latest`) to compare release versions. Your Firefly III URL, token, and financial data are never included in this request.

## Local Backups & Imports

CSV imports, CSV exports, and JSON snapshot backups are processed locally on your device and shared/saved only where you choose.

## Contact

Questions or privacy concerns can be opened in the [GitHub issue tracker](https://github.com/landxcape/amberfly/issues).
