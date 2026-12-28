---
title: "Credential schema (cs)"
description: "veranad commands of the cs module, v5 (unreleased)."
---

# Credential schema module (`cs`)

Generated from the help output of `veranad`, v5 (unreleased), by `scripts/gen-cli-reference.sh`. The [message catalog](../../network/message-catalog.md) lists every message of the module and who signs it.

## veranad tx cs

### `archive`

```text
Set the archive status of a credential schema. Use true to archive, false to unarchive

Usage:
  veranad tx cs archive [id] [archive] [flags]

Flags:
  -a, --account-number uint                       The account number of the signing account (offline mode only)
      --aux                                       Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                     Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                           The network chain ID
      --corporation account address or key name   
      --dry-run                                   ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                        Fee granter grants fees for the transaction
      --fee-payer string                          Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                               Fees to pay along with transaction; eg: 10uatom
      --from string                               Name or address of private key with which to sign
      --gas string                                gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                      adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                         Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                             Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                      help for archive
      --keyring-backend string                    Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                        The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                    Use a connected Ledger device
      --node string                               <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                               Note to add a description to the transaction (previously --memo)
      --offline                                   Offline mode (does not allow any online functionality)
  -o, --output string                             Output format (text|json) (default "json")
  -s, --sequence uint                             The sequence number of the signing account (offline mode only)
      --sign-mode string                          Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration                 TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                       DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                                Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                                 Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
  -y, --yes                                       Skip tx broadcasting prompt confirmation
```

### `create-credential-schema`

```text
Create a new credential schema of an ecosystem the corporation controls.

Parameters:
- ecosystem-id: Ecosystem ID
- json-schema: JSON schema (its $id is set to vpr:verana:<vpr id>:cs:<id>)
- issuer-mode: 1=OPEN, 2=ECOSYSTEM_ONBOARDING_PROCESS, 3=GRANTOR_ONBOARDING_PROCESS
- verifier-mode: as issuer-mode, or 4=CREDENTIAL (requires --verifier-credential-schema-ids)
- holder-onboarding-mode: 1=ISSUER_ONBOARDING_PROCESS, 2=NO_ONBOARDING_PROCESS
- pricing-asset-type: 2=COIN, 3=FIAT
- pricing-asset: denom for COIN, ISO-4217 code for FIAT
- digest-algorithm: sha384 or sha512
- subject-kind: 1=SERVICE, 2=PERSON
- credential-format: 1=W3C_JSONLD, 2=ANONCREDS, 3=SD_JWT, 4=MDOC

Flags:
- --presentation-mode: 1=PUBLIC, 2=ON_REQUEST, 3=ON_APPROVAL; mandatory for SERVICE, absent for PERSON
- --credential-anchoring: 1=NO_DIGEST, 2=DIGEST, 3=REVOCABLE_DIGEST; NO_DIGEST when absent for ANONCREDS
- --presentation-validity-period: e.g. 720h (0 when absent)
- --verifier-credential-schema-ids: SERVICE and PUBLIC schemas, when verifier-mode is CREDENTIAL
- the five --*-accreditation-validity-period flags (mandatory): days as JSON, '{"value":365}', '{}' for 0 (never expires)

Example:
$ veranad tx cs create-credential-schema 1 "$(cat schema.json)" 2 2 1 2 uvna sha384 1 1 --corporation <policy-address> --presentation-mode 2 --credential-anchoring 2 --issuer-grantor-accreditation-validity-period '{"value":365}' --verifier-grantor-accreditation-validity-period '{"value":365}' --issuer-accreditation-validity-period '{"value":365}' --verifier-accreditation-validity-period '{"value":180}' --holder-accreditation-validity-period '{}' --from <delegate>

Usage:
  veranad tx cs create-credential-schema [ecosystem-id] [json-schema] [issuer-mode] [verifier-mode] [holder-onboarding-mode] [pricing-asset-type] [pricing-asset] [digest-algorithm] [subject-kind] [credential-format] [flags]

Flags:
  -a, --account-number uint                                                                 The account number of the signing account (offline mode only)
      --aux                                                                                 Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                                                               Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                                                                     The network chain ID
      --corporation account address or key name                                             
      --credential-anchoring uint32                                                         1=NO_DIGEST, 2=DIGEST, 3=REVOCABLE_DIGEST; NO_DIGEST when absent for ANONCREDS
      --dry-run                                                                             ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                                                                  Fee granter grants fees for the transaction
      --fee-payer string                                                                    Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                                                                         Fees to pay along with transaction; eg: 10uatom
      --from string                                                                         Name or address of private key with which to sign
      --gas string                                                                          gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                                                                adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                                                                   Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                                                                       Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                                                                help for create-credential-schema
      --holder-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)             Accreditation validity period for holders in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --issuer-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)             Accreditation validity period for issuers in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --issuer-grantor-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)     Accreditation validity period for issuer grantors in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --keyring-backend string                                                              Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                                                                  The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                                                              Use a connected Ledger device
      --node string                                                                         <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                                                                         Note to add a description to the transaction (previously --memo)
      --offline                                                                             Offline mode (does not allow any online functionality)
  -o, --output string                                                                       Output format (text|json) (default "json")
      --presentation-mode uint32                                                            1=PUBLIC, 2=ON_REQUEST, 3=ON_APPROVAL; mandatory for a SERVICE schema, absent for a PERSON schema
      --presentation-validity-period duration                                               Presentation validity period in whole seconds, e.g. 720h (0 when absent; 0 for a PUBLIC schema)
  -s, --sequence uint                                                                       The sequence number of the signing account (offline mode only)
      --sign-mode string                                                                    Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration                                                           TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                                                                 DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                                                                          Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                                                                           Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --verifier-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)           Accreditation validity period for verifiers in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --verifier-credential-schema-ids uints                                                Ids of SERVICE and PUBLIC schemas, e.g. 3,4; only with verifier-mode 4=CREDENTIAL (default [])
      --verifier-grantor-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)   Accreditation validity period for verifier grantors in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
  -y, --yes                                                                                 Skip tx broadcasting prompt confirmation
```

### `update`

```text
Update the accreditation validity periods (mandatory, in days), and optionally the presentation validity period and the verifier credential schemas, of an existing credential schema.

The five --*-accreditation-validity-period flags are days as JSON, '{"value":365}', '{}' for 0 (never expires).

Example:
$ veranad tx cs update 1 --corporation <policy-address> --issuer-grantor-accreditation-validity-period '{"value":365}' --verifier-grantor-accreditation-validity-period '{"value":365}' --issuer-accreditation-validity-period '{"value":365}' --verifier-accreditation-validity-period '{"value":180}' --holder-accreditation-validity-period '{}' --presentation-validity-period 720h --from <delegate>

Usage:
  veranad tx cs update [id] [flags]

Flags:
  -a, --account-number uint                                                                 The account number of the signing account (offline mode only)
      --aux                                                                                 Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                                                               Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                                                                     The network chain ID
      --corporation account address or key name                                             
      --dry-run                                                                             ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                                                                  Fee granter grants fees for the transaction
      --fee-payer string                                                                    Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                                                                         Fees to pay along with transaction; eg: 10uatom
      --from string                                                                         Name or address of private key with which to sign
      --gas string                                                                          gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                                                                adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                                                                   Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                                                                       Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                                                                help for update
      --holder-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)             Accreditation validity period for holders in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --issuer-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)             Accreditation validity period for issuers in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --issuer-grantor-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)     Accreditation validity period for issuer grantors in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --keyring-backend string                                                              Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                                                                  The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                                                              Use a connected Ledger device
      --node string                                                                         <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                                                                         Note to add a description to the transaction (previously --memo)
      --offline                                                                             Offline mode (does not allow any online functionality)
  -o, --output string                                                                       Output format (text|json) (default "json")
      --presentation-validity-period duration                                               New presentation validity period in whole seconds, e.g. 720h; unchanged when absent
  -s, --sequence uint                                                                       The sequence number of the signing account (offline mode only)
      --sign-mode string                                                                    Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration                                                           TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                                                                 DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                                                                          Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                                                                           Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --verifier-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)           Accreditation validity period for verifiers in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
      --verifier-credential-schema-ids uints                                                New list of SERVICE and PUBLIC schema ids, e.g. 3,4, replacing the current one; unchanged when absent (default [])
      --verifier-grantor-accreditation-validity-period verana.cs.v1.OptionalUInt32 (json)   Accreditation validity period for verifier grantors in days, as JSON: '{"value":N}', '{}' for 0 (never expires); mandatory
  -y, --yes                                                                                 Skip tx broadcasting prompt confirmation
```

## veranad query cs

### `get-schema`

```text
Get a credential schema by its ID.

Example:
$ veranad query cs get-schema 1

Usage:
  veranad query cs get-schema [id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get-schema
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `params`

```text
Shows the parameters of the module

Usage:
  veranad query cs params [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for params
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `render-json-schema`

```text
Render the JSON schema definition for a credential schema.
Response will be in application/schema+json format.

Example:
$ veranad query cs render-json-schema 1

Usage:
  veranad query cs render-json-schema [id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for render-json-schema
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```
