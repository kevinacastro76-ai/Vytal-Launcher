# Security policy

- Never commit OAuth client secrets, signing keys, passwords, access tokens or refresh tokens.
- Use the official Microsoft authorization flow; the app must never collect Microsoft passwords.
- Keep tokens in Android secure storage and redact them from logs.
- Validate every downloaded artifact using trusted metadata and checksums when available.
- Restrict downloads to expected HTTPS origins and handle redirects carefully.
- Protect ZIP extraction against path traversal, symlink escape, oversized files and decompression bombs.
- Use least-privilege Android permissions.
- Ask consent before exporting diagnostics.
- Report vulnerabilities privately to the repository maintainers; do not publish exploit details before a fix is available.
