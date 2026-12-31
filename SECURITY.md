# Security Policy

Amberfly handles personal financial data and connects directly to self-hosted Firefly III instances using Personal Access Tokens. Security reports are taken seriously.

## Supported Versions

| Version | Supported |
| --- | --- |
| `0.3.x` | Yes |
| `< 0.3.0` | No |

## Reporting a Vulnerability

Please **do not** disclose security vulnerabilities in public GitHub issues or pull requests.

Instead, report privately using GitHub's **Security Advisories**:
- Go to **Security → Advisories → Report a vulnerability** on [`landxcape/amberfly`](https://github.com/landxcape/amberfly/security/advisories/new).

Please include:
- A clear description of the vulnerability and potential impact.
- Steps to reproduce (or a minimal proof of concept).
- Affected Amberfly version, Android version, and Firefly III version.

You can expect an initial acknowledgment within 7 days and a follow-up once the report has been triaged.

## Security Practices

- Use **HTTPS** when connecting to Firefly III (e.g., Tailscale Serve or a reverse proxy).
- Leave **Allow insecure HTTP** disabled except on trusted private networks.
- Amberfly stores your server URL and Personal Access Token using `flutter_secure_storage` (Android Keystore) and sends no data to third-party servers.
- Release signing keys (`*.jks`, `*.keystore`, `android/key.properties`) are strictly excluded from version control and injected only via GitHub Actions Secrets during tagged releases.
- Release artifacts can be verified against the included `SHA256SUMS.txt` and GitHub SLSA build provenance (`gh attestation verify <apk> --repo landxcape/amberfly`).
