# docs.verana.io

The Verana documentation: understand the open trust layer, build on it, look things up. Built with [Docusaurus](https://docusaurus.io/).

## Structure

```
docs/                     v5, the next version, served under /docs/next
  understand/             concepts, organised by the three pillars (ecosystems, identity, discovery)
  build/                  guides by job: Verifiable Services with VS Agent, ecosystems, hosting providers,
                          personal wallets, AI agents and MCP, running the infrastructure, moving from v4
  reference/              API references, network parameters, command line, credential schemas, glossary
versioned_docs/version-v4 v4, the released version, served at /docs
versioned_docs/version-v3 v3, old, served under /docs/v3
versioned_sidebars/       the sidebars of v4 and v3 (sidebars.ts is v5)
openapi/                  OpenAPI documents of the v4 releases, and of the v5 drafts in openapi/v5
                          (scripts/fetch-openapi.sh)
examples/                 the code samples of the v4 guides, and the nightly checks that run them on testnet;
                          the v5 samples are in examples/v5
templates/                page templates
redirects.ts              old URLs to their v4 page
```

Versions: v4 is the released version. Fix a v4 page in `versioned_docs/version-v4`, and a v5 page in `docs/`. v5 describes software with no stable release: it follows the draft specifications and the v5 pre-releases, and its pages say so. When v5 is released, run `npm run docusaurus docs:version v5` and set `lastVersion: 'v5'` in `docusaurus.config.ts`.

## Writing

- Concept pages (Understand) carry no field names, commands or API paths. One diagram minimum, in Mermaid.
- Guides (Build) follow `templates/guide.md`: Goal, Prerequisites, Steps, Verify, Troubleshooting, Next. Code comes from `examples/`.
- Front matter `rework: legacy | draft` shows a banner; remove it when a page is final.
- Copy rules: say participants and accreditations, not permissions; say onboarding process, never validation process (the modes are `ECOSYSTEM_ONBOARDING_PROCESS`, `GRANTOR_ONBOARDING_PROCESS`, `ISSUER_ONBOARDING_PROCESS`); no em-dashes; Verana with a capital V.

## Reference generation

```bash
npm run fetch-openapi     # pull the pinned OpenAPI documents
npm run regen-api-docs    # regenerate the API pages of v4 and v5 from openapi/
scripts/gen-cli-reference-v4.sh <path to a v4 veranad>   # v4 command line pages
scripts/gen-cli-reference.sh <path to a v5 veranad>      # v5 command line pages
```

`scripts/fetch-openapi.sh` pins one release tag per v4 component and one commit per v5 draft specification. Raise a pin when a new release or draft is documented. The v5 indexer pages in `docs/reference/indexer` are written by hand from the draft specification. When a new v4 release adds an API endpoint, also add its page to `versioned_sidebars/version-v4-sidebars.json`.

Generated pages are committed. A weekly workflow runs the first two commands and opens a pull request when something changed.

## Develop

```bash
npm install
npm start                 # http://localhost:3000
npm run build
npm run typecheck
```

The v3 pages carry PlantUML diagrams rendered through kroki.io at build time. New pages use Mermaid.

## Deploy

Pushes to `main` build and publish to GitHub Pages (`.github/workflows/deploy.yml`). Pull requests build only.
