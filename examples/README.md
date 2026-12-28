# Examples and checks

Files that guides include live here, in a folder named after the guide (for example `vs-00-quickstart/`).

`checks/` holds scripts that check claims of the guides against testnet. The workflow `.github/workflows/docs-check.yml` runs them daily. Each check runs only when its repository variable is set:

| Variable | Purpose |
|---|---|
| `DOCS_CHECK_AGENT_DID` | DID expected to resolve as trusted |
| `DEMO_UNTRUSTED_DID` | DID expected to resolve as untrusted |
| `VERANA_INDEXER` | Indexer to query, default `https://idx.testnet.verana.network` |
