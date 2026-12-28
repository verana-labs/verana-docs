---
title: "Trust deposit (td)"
description: "veranad commands of the td module, v5 (unreleased)."
---

# Trust deposit module (`td`)

Generated from the help output of `veranad`, v5 (unreleased), by `scripts/gen-cli-reference.sh`. The [message catalog](../../network/message-catalog.md) lists every message of the module and who signs it.

## veranad tx td

### `repay-slash`

```text
Repay the network debt of the corporation, or with --vs-id, --schema-id and --role the debt of one of its participations, at the current rate.

Usage:
  veranad tx td repay-slash [corporation] [flags]

Flags:
  -a, --account-number uint                                                                                                 The account number of the signing account (offline mode only)
      --aux                                                                                                                 Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                                                                                               Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                                                                                                     The network chain ID
      --dry-run                                                                                                             ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                                                                                                  Fee granter grants fees for the transaction
      --fee-payer string                                                                                                    Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                                                                                                         Fees to pay along with transaction; eg: 10uatom
      --from string                                                                                                         Name or address of private key with which to sign
      --gas string                                                                                                          gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                                                                                                adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                                                                                                   Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                                                                                                       Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                                                                                                help for repay-slash
      --keyring-backend string                                                                                              Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                                                                                                  The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                                                                                              Use a connected Ledger device
      --node string                                                                                                         <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                                                                                                         Note to add a description to the transaction (previously --memo)
      --offline                                                                                                             Offline mode (does not allow any online functionality)
  -o, --output string                                                                                                       Output format (text|json) (default "json")
      --role AccreditationRole (unspecified | issuer | verifier | issuer-grantor | verifier-grantor | ecosystem | holder)    (default unspecified)
      --schema-id uint                                                                                                      
  -s, --sequence uint                                                                                                       The sequence number of the signing account (offline mode only)
      --sign-mode string                                                                                                    Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration                                                                                           TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                                                                                                 DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                                                                                                          Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                                                                                                           Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --vs-id uint                                                                                                          
  -y, --yes                                                                                                                 Skip tx broadcasting prompt confirmation
```

## veranad query td

### `gas-price`

```text
Returns network_gas_price, network_gas_price_native of the current epoch, the epoch and its end, and max_gas_per_msg_type. The fee of a transaction is its gas limit times network_gas_price_native, rounded up, in uvna. A fee-granted transaction must keep its gas limit within the sum of max_gas_per_msg_type over its messages; estimate it by simulating the transaction with its fee granter set. Decimals print in their 18-decimal integer form (1000000000000000000 is 1); REST returns them as decimals.

Usage:
  veranad query td gas-price [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for gas-price
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `get-ecosystem-bar`

```text
Query the barred participations of a corporation in an ecosystem

Usage:
  veranad query td get-ecosystem-bar [ecosystem-id] [corporation-id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get-ecosystem-bar
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `get-participation-trust-deposit`

```text
Query the trust deposit of a participation; role is issuer, verifier, issuer-grantor, verifier-grantor, holder or ecosystem. Decimals print in their 18-decimal integer form (1000000000000000000 is 1); REST returns them as decimals.

Usage:
  veranad query td get-participation-trust-deposit [vs-id] [schema-id] [role] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get-participation-trust-deposit
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `get-trust-deposit`

```text
Get the trust deposit information for a given corporation id. Decimals print in their 18-decimal integer form (1000000000000000000 is 1); REST returns them as decimals.

Usage:
  veranad query td get-trust-deposit [corporation-id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get-trust-deposit
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `params`

```text
Shows the parameters of the module. Decimals print in their 18-decimal integer form (1000000000000000000 is 1); REST returns them as decimals.

Usage:
  veranad query td params [flags]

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
