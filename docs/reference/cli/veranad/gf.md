---
title: "Governance framework (gf)"
description: "veranad commands of the gf module, v5 (unreleased)."
---

# Governance framework module (`gf`)

Generated from the help output of `veranad`, v5 (unreleased), by `scripts/gen-cli-reference.sh`. The [message catalog](../../network/message-catalog.md) lists every message of the module and who signs it.

## veranad tx gf

### `accept-corporation-gf`

```text
[MOD-GF-MSG-4] Accept, as its delegate, the version in force of a corporation's governance framework

Usage:
  veranad tx gf accept-corporation-gf [corporation-id] [version] [flags]

Flags:
  -a, --account-number uint         The account number of the signing account (offline mode only)
      --aux                         Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string       Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string             The network chain ID
      --dry-run                     ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string          Fee granter grants fees for the transaction
      --fee-payer string            Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                 Fees to pay along with transaction; eg: 10uatom
      --from string                 Name or address of private key with which to sign
      --gas string                  gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float        adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string           Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only               Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                        help for accept-corporation-gf
      --keyring-backend string      Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string          The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                      Use a connected Ledger device
      --node string                 <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                 Note to add a description to the transaction (previously --memo)
      --offline                     Offline mode (does not allow any online functionality)
  -o, --output string               Output format (text|json) (default "json")
  -s, --sequence uint               The sequence number of the signing account (offline mode only)
      --sign-mode string            Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration   TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint         DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                  Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                   Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
  -y, --yes                         Skip tx broadcasting prompt confirmation
```

### `accept-gf-version`

```text
The signer (--from) is an authorized delegate, or the corporation's policy_address on the group-proposal path.

Usage:
  veranad tx gf accept-gf-version [corporation] [version] [flags]

Flags:
  -a, --account-number uint         The account number of the signing account (offline mode only)
      --aux                         Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string       Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string             The network chain ID
      --dry-run                     ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --ecosystem-id uint           
      --fee-granter string          Fee granter grants fees for the transaction
      --fee-payer string            Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                 Fees to pay along with transaction; eg: 10uatom
      --from string                 Name or address of private key with which to sign
      --gas string                  gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float        adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string           Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only               Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                        help for accept-gf-version
      --keyring-backend string      Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string          The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                      Use a connected Ledger device
      --network                     
      --node string                 <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                 Note to add a description to the transaction (previously --memo)
      --offline                     Offline mode (does not allow any online functionality)
  -o, --output string               Output format (text|json) (default "json")
  -s, --sequence uint               The sequence number of the signing account (offline mode only)
      --sign-mode string            Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration   TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint         DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                  Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                   Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
  -y, --yes                         Skip tx broadcasting prompt confirmation
```

### `add-governance-framework-document`

```text
Add or replace a document of a draft version of an ecosystem's framework (--corporation and --ecosystem-id), of the corporation's own framework (--corporation) or, signed by the council, of the network framework (--network). The signer (--from) is an authorized delegate, the corporation's policy_address on the group-proposal path, or the council account on the network path.

Usage:
  veranad tx gf add-governance-framework-document [doc-language] [doc-url] [doc-digest-sri] [version] [flags]

Flags:
  -a, --account-number uint                       The account number of the signing account (offline mode only)
      --aux                                       Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                     Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                           The network chain ID
      --corporation account address or key name   policy_address of the corporation; absent with --network
      --dry-run                                   ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --ecosystem-id uint                         ecosystem whose framework is targeted; omit for the corporation's own
      --fee-granter string                        Fee granter grants fees for the transaction
      --fee-payer string                          Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                               Fees to pay along with transaction; eg: 10uatom
      --from string                               Name or address of private key with which to sign
      --gas string                                gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                      adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                         Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                             Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                      help for add-governance-framework-document
      --keyring-backend string                    Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                        The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                    Use a connected Ledger device
      --network                                   target the network governance framework (signer: the council account)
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

### `increase-active-gf-version`

```text
Activate the next version of an ecosystem's framework (--corporation and --ecosystem-id), of the corporation's own framework (--corporation) or, signed by the council, of the network framework (--network). The next version must exist and have a document in the subject's language. acceptance-grace (e.g. 720h) is at least gf_acceptance_grace_min. The signer (--from) is an authorized delegate, the corporation's policy_address on the group-proposal path, or the council account on the network path.

Usage:
  veranad tx gf increase-active-gf-version [acceptance-grace] [flags]

Flags:
  -a, --account-number uint                       The account number of the signing account (offline mode only)
      --aux                                       Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                     Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                           The network chain ID
      --corporation account address or key name   policy_address of the corporation; absent with --network
      --dry-run                                   ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --ecosystem-id uint                         ecosystem whose framework is targeted; omit for the corporation's own
      --fee-granter string                        Fee granter grants fees for the transaction
      --fee-payer string                          Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                               Fees to pay along with transaction; eg: 10uatom
      --from string                               Name or address of private key with which to sign
      --gas string                                gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                      adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                         Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                             Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                      help for increase-active-gf-version
      --keyring-backend string                    Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                        The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                    Use a connected Ledger device
      --network                                   target the network governance framework (signer: the council account)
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

## veranad query gf

### `get-ecosystem-acceptance`

```text
Get the last version of an ecosystem's governance framework a corporation accepted

Usage:
  veranad query gf get-ecosystem-acceptance [ecosystem-id] [corporation-id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get-ecosystem-acceptance
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `get-governance-framework-version`

```text
Get a GovernanceFrameworkVersion by ID. Returns the version + all nested GovernanceFrameworkDocument entries. Use --preferred-language to filter to one document per version.

Usage:
  veranad query gf get-governance-framework-version [id] [flags]

Flags:
      --grpc-addr string            the gRPC endpoint to use for this chain
      --grpc-insecure               allow gRPC over insecure channels, if not the server must use TLS
      --height int                  Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                        help for get-governance-framework-version
      --keyring-backend string      Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string          The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                   Do not indent JSON output
      --node string                 <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string               Output format (text|json) (default "text")
      --preferred-language string   If set, return one document: in this BCP 47 language, else in the owner's language, else the earliest.
```

### `params`

```text
Get the current MOD-GF module parameters

Usage:
  veranad query gf params [flags]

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
