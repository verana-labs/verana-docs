---
title: Environment variables
description: Every environment variable of the VS Agent container, grouped by the decision it answers.
---

# VS Agent environment variables

This page lists the variables of VS Agent 2.1. The agent reads them once, at startup, from its environment and from a `.env` file in its working directory. When a required variable is missing, the agent stops with `Invalid configuration:` and one line per problem. Source: specification section `VSA-VTI-CFG-ENV`.

## Identity and corporation

| Variable | Required | Meaning |
|---|---|---|
| `VERANA_CORPORATION_ID` | yes | Id of the corporation the agent acts for. The agent is one of its VS operators. |
| `VERANA_ACCOUNT_MNEMONIC` | yes | BIP-39 mnemonic of the agent's own account on the network. This account signs the transactions the corporation has authorized it for. Keep it secret. |

## Network

| Variable | Required | Meaning |
|---|---|---|
| `VERANA_RPC_ENDPOINT_URL` | yes | RPC of a Verana node, for example `https://rpc.testnet.verana.network`. Used to broadcast transactions. |
| `VERANA_INDEXER_BASE_URL` | yes | Indexer API, for example `https://idx.testnet.verana.network`. The agent reads all chain state from the indexer, never from the node. |
| `VERANA_CHAIN_ID` | no | Chain id, for example `vna-testnet-1`. The agent starts without it, but it needs it to verify Verifiable Public Registries, including the parent check in delegated mode. Without it the trust check of onboarding and issuance flows is off and every peer is accepted. Set it. |
| `VERANA_INDEXER_SUBSCRIPTION_SCOPE` | no | `did` (default) subscribes to events about the agent's DID only; `corporation` subscribes to every event of the corporation. |
| `VERANA_INDEXER_DEFAULT_HANDLERS_OVERRIDE` | no | Comma-separated indexer event types whose built-in reaction is disabled, or `*`. The backend still receives them as `vpr.notification` events and reacts itself. The agent still refreshes its authorization cache, and anchors its self-issued credentials, on the events that need it. |
| `VERANA_GAS_ADJUSTMENT` | no | Multiplier applied to simulated gas. A positive number, default `1.5`. Raise it on `out of gas` after a successful simulation. |
| `VERANA_GAS_PRICE` | no | Price per unit of gas, for example `0.01uvna`. Default `1uvna`. The networks accept `0.0025uvna` or more. |

## Agent mode

| Variable | Required | Meaning |
|---|---|---|
| `AGENT_MODE` | no | `standalone` (default): the agent obtains its own ECS Organization or Persona credential and issues its own Service credential. `delegated`: a parent Verifiable Service issues this agent's Service credential and carries the Organization or Persona credential. |
| `AGENT_DELEGATED_PARENT_VS_DID` | when delegated | DID of the parent Verifiable Service. |
| `TRUSTED_ECS_ECOSYSTEM_DIDS` | when standalone | Comma-separated DIDs of the ECS ecosystems the agent trusts for essential schemas. Optional in delegated mode, where it restricts which ecosystems are accepted. |
| `AGENT_UNSAFE_SKIP_OWN_AUTHORIZATION` | no | `true` lets the agent create credential offers and presentation requests without its own active accreditation. For demo services that wallets must refuse. Never set it in production. Default `false`. |

## ECS credential claims

The claims the agent proposes for its own ECS credentials. The `id` claim and every `*DigestSri` claim are derived by the agent: it fetches each paired URI and computes the digest. A URI that cannot be fetched stops the flow with an error naming the variable.

| Variable | Claim | When read |
|---|---|---|
| `ECS_CLAIMS_ORG_NAME`, `ECS_CLAIMS_ORG_LOGO_URI`, `ECS_CLAIMS_ORG_REGISTRY_ID`, `ECS_CLAIMS_ORG_REGISTRY_URI`, `ECS_CLAIMS_ORG_ADDRESS`, `ECS_CLAIMS_ORG_COUNTRY_CODE`, `ECS_CLAIMS_ORG_LEGAL_JURISDICTION`, `ECS_CLAIMS_ORG_ORGANIZATION_KIND`, `ECS_CLAIMS_ORG_LEI` | ECS Organization `name`, `logoUri`, `registryId`, `registryUri`, `address`, `countryCode`, `legalJurisdiction`, `organizationKind`, `lei` | Standalone mode |
| `ECS_CLAIMS_PERSONA_NAME`, `ECS_CLAIMS_PERSONA_DESCRIPTION`, `ECS_CLAIMS_PERSONA_DESCRIPTION_FORMAT`, `ECS_CLAIMS_PERSONA_AVATAR_URI`, `ECS_CLAIMS_PERSONA_CONTROLLER_COUNTRY_CODE`, `ECS_CLAIMS_PERSONA_CONTROLLER_JURISDICTION` | ECS Persona `name`, `description`, `descriptionFormat`, `avatarUri`, `controllerCountryCode`, `controllerJurisdiction` | Standalone mode |
| `ECS_CLAIMS_SERVICE_NAME`, `ECS_CLAIMS_SERVICE_TYPE`, `ECS_CLAIMS_SERVICE_DESCRIPTION`, `ECS_CLAIMS_SERVICE_LOGO_URI`, `ECS_CLAIMS_SERVICE_MINIMUM_AGE_REQUIRED`, `ECS_CLAIMS_SERVICE_TERMS_AND_CONDITIONS_URI`, `ECS_CLAIMS_SERVICE_PRIVACY_POLICY_URI` | ECS Service `name`, `type`, `description`, `logoUri`, `minimumAgeRequired`, `termsAndConditionsUri`, `privacyPolicyUri`. All seven are required in standalone mode; the minimum age is a whole number. | Standalone mode. In delegated mode, proposed to the parent when set |
| `ECS_CLAIMS_SERVICE_DESCRIPTION_FORMAT` | ECS Service `descriptionFormat` (`text/plain` or `text/markdown`) | Optional |

The agent can serve placeholder resources for a logo, terms and privacy policy at `/vt/default/logo.svg`, `/vt/default/terms.html` and `/vt/default/privacy.html`, so a first deployment can point the URI variables at itself.

## Runtime

| Variable | Required | Meaning |
|---|---|---|
| `PUBLIC_API_BASE_URL` | yes | Public `https://` base URL where peers reach the agent. The DID is derived from it, and the agent refuses to start if it later changes. A base path is allowed; credentials in the URL are rejected. |
| `PUBLIC_API_PORT` | no | Port of the public listener inside the container. Default `3001`. |
| `AGENT_PUBLIC_DID_METHOD` | no | `webvh` (default) or `web`. Chosen once, at first start. |
| `USE_CORS` | no | `true` lets any browser origin call the public API. It does not apply to the Admin API. Default `false`. |
| `ENABLE_PUBLIC_API_SWAGGER` | no | The public listener serves its API description at `/api` unless this is `false`. Default on. |
| `VS_AGENT_PLUGINS` | no | Built-in plugins to load, comma-separated: `chat`, `mrtd`. The image sets it: `chat` for `vs-agent`, `chat,mrtd` for `vs-agent-mrtd`. |
| `VS_AGENT_PLUGIN_PACKAGES` | no | Comma-separated names of external plugin packages (npm) to load after the built-in ones. The agent refuses to start when one cannot be loaded. A plugin runs with the full rights of the agent. See [external plugin packages](https://github.com/verana-labs/vs-agent/blob/main/apps/vs-agent/README.md#external-plugin-packages). |
| `VS_AGENT_PLUGIN_DIR` | no | Directory where the external plugin packages are installed. Default: the `plugins` directory of the app, `/www/apps/vs-agent/plugins` in the image. |
| `MRTD_MASTER_LIST_CSCA_LOCATION` | no | Path or URL of the CSCA master list (LDIF) for the MRTD plugin (passport reading). Needs the `vs-agent-mrtd` image. |
| `UI_NETWORK_BADGE` | no | Text of a network badge in the header of the agent's web page, for example `Testnet`. No badge when unset. |
| `UI_SHOW_PLACEHOLDER_MESSAGE` | no | `true` shows a banner that presents the web page as the placeholder of a Verana business wallet. Default `false`. |

## Wallet and database

The agent stores its keys and records in an encrypted wallet: a SQLite file by default, or PostgreSQL when `POSTGRES_HOST` is set.

| Variable | Required | Meaning |
|---|---|---|
| `AGENT_WALLET_KEY` | no | Secret that encrypts the wallet. Default `test-vs-agent`: set your own secret before the first start, and keep it with your backups. |
| `AGENT_WALLET_ID` | no | Name of the wallet, and of the database in PostgreSQL. Default `test-vs-agent`. |
| `AGENT_WALLET_KEY_DERIVATION_METHOD` | no | `ARGON2I_MOD` (default), `ARGON2I_INT` or `RAW`. |
| `POSTGRES_HOST` | no | PostgreSQL host, with `:port` if needed. Unset means SQLite. |
| `POSTGRES_USER`, `POSTGRES_PASSWORD` | when `POSTGRES_HOST` | PostgreSQL account. The agent creates the database with it. `POSTGRES_ADMIN_USER` and `POSTGRES_ADMIN_PASSWORD` have no effect. |
| `TAILS_DIRECTORY_PATH` | no | Directory of the AnonCreds tails files. Default `.afj/data/tails` in the home directory of the process. |
| `AGENT_AUTO_UPDATE_STORAGE_ON_STARTUP` | no | The agent migrates the stored records at startup unless this is `false`. Default on. |

## Administration API

| Variable | Required | Meaning |
|---|---|---|
| `ADMIN_API_PORT` | no | Port of the admin listener. Default `3000`. Must differ from the public port. |
| `ADMIN_API_AUTH_MODE` | no | `internal` (default): only trusted networks may call. `corporation`: external callers authenticate with an account signature. |
| `ADMIN_API_TRUSTED_NETWORKS` | no | CIDR blocks served without authentication. Default `127.0.0.0/8,::1/128`. Keep the address of any public ingress out of this list. |
| `ADMIN_API_PUBLIC_URL` | when corporation mode | Public `https://` origin of the Admin API, with no path. Set it in corporation mode only. Also published in the DID Document as a `VsAgentAdminAPI` service entry. |
| `ADMIN_API_CORPORATION_ALLOWED_ACCOUNTS` | when corporation mode | Account addresses allowed to call from outside, comma-separated. This allowlist is the whole authorization model for external callers. |
| `ADMIN_API_CORS_ORIGINS` | no | Browser origins that may call the Admin API cross-origin, comma-separated: `https://` origins with no path, `http://` only for `localhost`, `127.0.0.1` and `[::1]`. Empty means no cross-origin call. A browser inside a trusted network needs no token, so a listed origin open there can call every method. |

## Events

| Variable | Required | Meaning |
|---|---|---|
| `EVENTS_WEBHOOK_URL` | no | Webhook that receives every event by HTTP `POST`. Unset means no events. See [Events](./events.md). |
| `EVENTS_WEBHOOK_API_KEY` | no | Sent as `Authorization: Bearer` on every delivery. |

## OpenID4VC

| Variable | Required | Meaning |
|---|---|---|
| `OID4VC_CONFIG_FILE_LOCATION` | no | Path or `https://` URL of the OpenID4VC configuration file. Setting it enables both the issuer and the verifier capability and their public endpoints; unset means no OpenID4VC. |
| `OID4VC_CREDENTIAL_OFFER_EXPIRATION_SECONDS` | no | Lifetime of a credential offer. From `60` to `7776000`, default `900`. |
| `OID4VC_PRESENTATION_REQUEST_EXPIRATION_SECONDS` | no | Lifetime of a presentation request. From `60` to `7776000`, default `900`. |

The file is JSON and every key is optional, so `{}` is valid. It holds what the agent cannot derive: the signing mode of each capability, the X.509 roots of wallet and key attestations, and the DPoP rule of the token endpoint.

```json
{
  "issuer": {
    "dpopRequired": true,
    "signing": { "configured": { "certificateChain": ["..."], "privateJwk": { } } },
    "walletAttestationCertificates": [],
    "keyAttestationCertificates": []
  },
  "verifier": {
    "signing": { "configured": { "certificateChain": ["..."], "privateJwk": { } } }
  }
}
```

`issuer.dpopRequired` is `true` by default: the token endpoint refuses a request without a DPoP proof. Set it to `false` to let wallets without DPoP receive a bearer token.

With `signing` absent, the agent generates a self-signed P-256 certificate per capability and publishes its key in the DID Document. That is development signing, not for production. With `signing.configured`, the operator supplies the certificate chain (leaf first, carrying the agent DID as a URI SAN) and the private key, and publishes the key in the DID Document before startup.

## Logging

| Variable | Default | Values |
|---|---|---|
| `AGENT_LOG_LEVEL` | `warn` | `trace`, `debug`, `info`, `warn`, `error`, `off` |
| `ADMIN_API_LOG_LEVEL` | `info` | same |

## Old names

The agent still reads these names from 1.x until 3.0.0, and you should rename them.

| Old name | New name |
|---|---|
| `ADMIN_LOG_LEVEL` | `ADMIN_API_LOG_LEVEL` |
| `ADMIN_PORT` | `ADMIN_API_PORT` |
| `AGENT_PORT` | `PUBLIC_API_PORT` |
| `MASTER_LIST_CSCA_LOCATION` | `MRTD_MASTER_LIST_CSCA_LOCATION` |

Other 1.x variables, for example `EVENTS_BASE_URL`, have no effect: the agent only warns about them.

The agent does not use Redis, and no `REDIS_*` variable exists.
