# Privacy Policy

Amberfly is an open-source, unofficial Android client for [Firefly III](https://www.firefly-iii.org/). This policy applies to all distributions of Amberfly, including Google Play and GitHub Releases APKs.

## Data Collected

Amberfly has no backend, analytics, crash reporting, advertising, or tracking. The developer does not collect, sell, or share your personal or financial data.

- **Your Firefly III data** (transactions, accounts, categories, budgets, piggy banks, attachments) is stored locally on your device in an SQLite database (Drift) and synced directly between your device and the Firefly III server URL you configure.
- **Your server URL and Personal Access Token** are stored locally using `flutter_secure_storage` (Android Keystore). They are sent only to the Firefly III server URL you configure.

## Network Requests

- **Firefly III API:** Sent directly to your configured server URL over HTTPS (or HTTP only if you explicitly enable **Allow insecure HTTP** for trusted private networks).
- **Google Play Store (when used):** Google Play builds use the Google Play In-App Updates API when you tap **Check for updates**, and **Rate on Google Play** opens the Play Store app or web listing. Those requests are handled by Google Play under Google's own privacy policy.
- **GitHub update check (manual only, non-Play builds):** Only when you choose **Check on GitHub**, Amberfly sends an unauthenticated request to GitHub (`https://api.github.com/repos/landxcape/amberfly/releases/latest`) to compare release versions. Your Firefly III URL, token, and financial data are never included in this request.

## Local Backups, Imports & Accounts

CSV imports, CSV exports, and JSON snapshot backups are processed locally on your device and saved or shared only where you choose. Amberfly does not create or host user accounts—your data lives on your device and your own Firefly III instance. Uninstalling the app removes local app data stored on your device.

## Children's Privacy

Amberfly is a personal finance tool intended for adults and is not directed at children under 13.

## Contact

Questions or privacy concerns can be opened in the [GitHub issue tracker](https://github.com/landxcape/amberfly/issues).
