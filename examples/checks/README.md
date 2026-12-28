# Checks

Scripts the daily workflow `docs-check.yml` runs against testnet. Each prints one line per check and exits non-zero on failure.

| Script | Guide | What it proves |
|---|---|---|
| `resolve.sh <did> trusted` | VS-00, VS-23 | The DID in `DOCS_CHECK_AGENT_DID` still resolves as trusted |
| `resolve.sh <did> untrusted` | VS-30 | The playground's untrusted demo service still resolves as untrusted |

There are no checks that create state yet.
