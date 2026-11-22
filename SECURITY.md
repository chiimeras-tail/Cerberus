# Security

## What Cerberus does with your data
- Chats stay on the computer. There is no cloud service and no telemetry in the helper, and works completely offline.
- File indexing is read-only. The index lives in RAM unless you save it.
- A saved index is encrypted (AES-256-GCM, key from your passphrase via PBKDF2-SHA256) and stored in the host's per-user cache folder.
- The local web server binds to `127.0.0.1` only and requires a per-session random token.

## Limits
- The guessing delay on a wrong passphrase is only one second; use a strong passphrase.
- Do not use Cerberus on computers you are not authorized to access.

## Reporting a problem
Open a GitHub issue, or contact the maintainer privately for anything sensitive: [chiimeras_tail@proton.me].
