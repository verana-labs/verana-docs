---
title: "Accreditation (ac)"
description: "veranad commands of the ac module, v5 (unreleased)."
---

# Accreditation module (`ac`)

Generated from the help output of `veranad`, v5 (unreleased), by `scripts/gen-cli-reference.sh`. The [message catalog](../../network/message-catalog.md) lists every message of the module and who signs it.

## veranad tx ac

### `create-root`

```text
[MOD-AC-MSG-7]

Usage:
  veranad tx ac create-root [corporation] [schema-id] [vs-id] [validation-fees] [issuance-fees] [verification-fees] [flags]

Flags:
  -a, --account-number uint                    The account number of the signing account (offline mode only)
      --aux                                    Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                  Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                        The network chain ID
      --dry-run                                ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --effective-from timestamp (RFC 3339)    start of the window, RFC 3339 in whole seconds, not before the block time (default the block time)
      --effective-until timestamp (RFC 3339)   end of the window, exclusive, RFC 3339 in whole seconds (unset: no end)
      --fee-granter string                     Fee granter grants fees for the transaction
      --fee-payer string                       Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                            Fees to pay along with transaction; eg: 10uatom
      --from string                            Name or address of private key with which to sign
      --gas string                             gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                   adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                      Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                          Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                   help for create-root
      --keyring-backend string                 Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                     The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                 Use a connected Ledger device
      --node string                            <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                            Note to add a description to the transaction (previously --memo)
      --offline                                Offline mode (does not allow any online functionality)
  -o, --output string                          Output format (text|json) (default "json")
  -s, --sequence uint                          The sequence number of the signing account (offline mode only)
      --sign-mode string                       Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration              TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                    DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                             Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                              Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
  -y, --yes                                    Skip tx broadcasting prompt confirmation
```

### `record-issuance`

```text
[MOD-AC-MSG-10] Signed by the VS account of the issuer's service entry. Exactly one of --issuer-accreditation-id and --issuer-vs-id; --credential-digest (base64 or hex) unless the schema anchors no digest; --credential-valid-until, in whole seconds, under REVOCABLE_DIGEST only; --max-trust-fees-set with --max-trust-fees to refuse an exchange whose trust fees exceed it.

Usage:
  veranad tx ac record-issuance [corporation] [exchange-id] [schema-id] [flags]

Flags:
  -a, --account-number uint                           The account number of the signing account (offline mode only)
      --aux                                           Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                         Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                               The network chain ID
      --credential-digest binary                      the credential digest, base64, hex or a file; unless the schema anchors no digest
      --credential-valid-until timestamp (RFC 3339)   the expiry of the credential under REVOCABLE_DIGEST, RFC 3339 in whole seconds
      --dry-run                                       ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                            Fee granter grants fees for the transaction
      --fee-payer string                              Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                                   Fees to pay along with transaction; eg: 10uatom
      --from string                                   Name or address of private key with which to sign
      --gas string                                    gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                          adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                             Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                                 Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                          help for record-issuance
      --issuer-accreditation-id uint                  the issuer's active ISSUER entry for the schema
      --issuer-vs-id uint                             the issuer's service entry, when it holds no active ISSUER entry (OPEN issuer onboarding only)
      --keyring-backend string                        Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                            The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                        Use a connected Ledger device
      --max-trust-fees uint                           the most accepted as the sum of the discounted trust fees, in the schema's pricing asset; needs --max-trust-fees-set
      --max-trust-fees-set                            set to apply --max-trust-fees, which may be 0
      --node string                                   <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                                   Note to add a description to the transaction (previously --memo)
      --offline                                       Offline mode (does not allow any online functionality)
  -o, --output string                                 Output format (text|json) (default "json")
  -s, --sequence uint                                 The sequence number of the signing account (offline mode only)
      --sign-mode string                              Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration                     TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                           DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                                    Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                                     Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --vua-issuer-accreditation-id uint              with a verifiable user agent as holder, the ISSUER entry of its vendor
  -y, --yes                                           Skip tx broadcasting prompt confirmation
```

### `record-presentation`

```text
[MOD-AC-MSG-16] Signed by the VS account of the verifier's service entry. Exactly one of --verifier-accreditation-id and --verifier-vs-id, and one of --issuer-accreditation-id and --issuer-vs-id; --presentation-digest (base64 or hex) is required when the schema's presentation_validity_period is positive; --max-trust-fees-set with --max-trust-fees to refuse an exchange whose trust fees exceed it.

Usage:
  veranad tx ac record-presentation [corporation] [exchange-id] [schema-id] [flags]

Flags:
  -a, --account-number uint                The account number of the signing account (offline mode only)
      --aux                                Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string              Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                    The network chain ID
      --dry-run                            ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --fee-granter string                 Fee granter grants fees for the transaction
      --fee-payer string                   Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                        Fees to pay along with transaction; eg: 10uatom
      --from string                        Name or address of private key with which to sign
      --gas string                         gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float               adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                  Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                      Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                               help for record-presentation
      --issuer-accreditation-id uint       the issuer's ISSUER entry the credential was anchored under, or an effective one
      --issuer-vs-id uint                  the issuer's service entry, when it holds no active ISSUER entry
      --keyring-backend string             Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                 The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                             Use a connected Ledger device
      --max-trust-fees uint                the most accepted as the sum of the discounted trust fees, in the schema's pricing asset; needs --max-trust-fees-set
      --max-trust-fees-set                 set to apply --max-trust-fees, which may be 0
      --node string                        <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                        Note to add a description to the transaction (previously --memo)
      --offline                            Offline mode (does not allow any online functionality)
  -o, --output string                      Output format (text|json) (default "json")
      --presentation-digest binary         the presentation digest, base64, hex or a file
  -s, --sequence uint                      The sequence number of the signing account (offline mode only)
      --sign-mode string                   Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration          TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                         Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                          Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --verifier-accreditation-id uint     the verifier's active VERIFIER entry for the schema
      --verifier-vs-id uint                the verifier's service entry, when it holds no active VERIFIER entry (OPEN or CREDENTIAL verifier onboarding)
      --vua-issuer-accreditation-id uint   with a verifiable user agent as holder, the ISSUER entry of its vendor
  -y, --yes                                Skip tx broadcasting prompt confirmation
```

### `renew-onboarding`

```text
[MOD-AC-MSG-2] Same validator; escrows the validation fees and the deposit-bound amount again.

Usage:
  veranad tx ac renew-onboarding [corporation] [id] [flags]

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
  -h, --help                        help for renew-onboarding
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

### `revoke`

```text
[MOD-AC-MSG-9]

Usage:
  veranad tx ac revoke [corporation] [id] [flags]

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
  -h, --help                        help for revoke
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

### `self-create`

```text
[MOD-AC-MSG-14] role is issuer or verifier.

Usage:
  veranad tx ac self-create [corporation] [role] [validator-accreditation-id] [vs-id] [flags]

Flags:
  -a, --account-number uint                    The account number of the signing account (offline mode only)
      --aux                                    Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                  Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                        The network chain ID
      --dry-run                                ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --effective-from timestamp (RFC 3339)    start of the window, RFC 3339 in whole seconds, not before the block time and inside the root's window (default the block time)
      --effective-until timestamp (RFC 3339)   end of the window, exclusive, RFC 3339 in whole seconds; required under a root that ends, and not after it
      --fee-granter string                     Fee granter grants fees for the transaction
      --fee-payer string                       Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                            Fees to pay along with transaction; eg: 10uatom
      --from string                            Name or address of private key with which to sign
      --gas string                             gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                   adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                      Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                          Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                   help for self-create
      --keyring-backend string                 Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                     The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                 Use a connected Ledger device
      --node string                            <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                            Note to add a description to the transaction (previously --memo)
      --offline                                Offline mode (does not allow any online functionality)
  -o, --output string                          Output format (text|json) (default "json")
  -s, --sequence uint                          The sequence number of the signing account (offline mode only)
      --sign-mode string                       Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration              TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                    DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                             Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                              Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --validation-fees uint                   fees a holder pays this issuer per onboarding process, in the schema's pricing asset (issuer only)
      --verification-fees uint                 fees a verifier pays this issuer per verification, in the schema's pricing asset (issuer only)
  -y, --yes                                    Skip tx broadcasting prompt confirmation
```

### `set-effective-until`

```text
[MOD-AC-MSG-8] effective-until takes whole seconds and must be later than now; the window of an entry that has ended is not reopened.

Usage:
  veranad tx ac set-effective-until [corporation] [id] [effective-until] [flags]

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
  -h, --help                        help for set-effective-until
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

### `set-participation-exclusion`

```text
Set or lift the exclusion of a participation

Usage:
  veranad tx ac set-participation-exclusion [corporation] [vs-id] [schema-id] [role] [excluded] [flags]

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
  -h, --help                        help for set-participation-exclusion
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

### `slash-participation-trust-deposit`

```text
Slash the given fraction, a decimal in (0, 1] such as 0.5, of the trust units of participation (vs-id, schema-id, role); with --exclude the ecosystem controller also excludes it. The controller revokes every validated entry of the participation; a validator ancestor only the entries of its own branch. role is issuer, verifier, issuer-grantor, verifier-grantor, holder or ecosystem.

Usage:
  veranad tx ac slash-participation-trust-deposit [corporation] [vs-id] [schema-id] [role] [percent] [flags]

Flags:
  -a, --account-number uint         The account number of the signing account (offline mode only)
      --aux                         Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string       Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string             The network chain ID
      --dry-run                     ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --exclude                     also exclude the participation until the ecosystem controller lifts it (controller only)
      --fee-granter string          Fee granter grants fees for the transaction
      --fee-payer string            Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                 Fees to pay along with transaction; eg: 10uatom
      --from string                 Name or address of private key with which to sign
      --gas string                  gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float        adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string           Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only               Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                        help for slash-participation-trust-deposit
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

### `start-onboarding`

```text
[MOD-AC-MSG-1] Escrows the validation fees and the deposit-bound amount from the corporation's funding account. The signer (--from) is a delegate of the corporation, or its policy_address on the group-proposal path. role is issuer-grantor, verifier-grantor, issuer, verifier or holder.

Usage:
  veranad tx ac start-onboarding [corporation] [role] [validator-accreditation-id] [vs-id] [flags]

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
  -h, --help                        help for start-onboarding
      --issuance-fees uint          requested issuance fees of the entry, in the schema's pricing asset; the validator sets the agreed ones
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
      --validation-fees uint        requested validation fees of the entry, in the schema's pricing asset; the validator sets the agreed ones
      --verification-fees uint      requested verification fees of the entry, in the schema's pricing asset; the validator sets the agreed ones
      --vua-reward-rate decimal     reward rate of an issuer entry, a decimal such as 0.05 (unset: the global rate)
  -y, --yes                         Skip tx broadcasting prompt confirmation
```

### `trigger-resolver`

```text
Ask for a trust resolution of the service entry --vs-id, or of the entry of accreditation --id; exactly one of the two.

Usage:
  veranad tx ac trigger-resolver [corporation] [flags]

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
  -h, --help                        help for trigger-resolver
      --id uint                     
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
      --vs-id uint                  
  -y, --yes                         Skip tx broadcasting prompt confirmation
```

### `validate-onboarding`

```text
[MOD-AC-MSG-3] corporation is the validator's. The signer (--from) is a delegate, the VS account of the validator entry, or the policy_address on the group-proposal path. The discounts are decimals in [0, 1], such as 0.5; 0 for none. A renewal repeats the fees and discounts of the entry, and is refused once the window of the entry has ended: withdraw it. --onboarding-summary-digest is an SRI string in the schema's digest algorithm (sha384-<base64>).

Usage:
  veranad tx ac validate-onboarding [corporation] [id] [issuance-fee-discount] [verification-fee-discount] [flags]

Flags:
  -a, --account-number uint                    The account number of the signing account (offline mode only)
      --aux                                    Generate aux signer data instead of sending a tx
  -b, --broadcast-mode string                  Transaction broadcasting mode (sync|async) (default "sync")
      --chain-id string                        The network chain ID
      --dry-run                                ignore the --gas flag and perform a simulation of a transaction, but don't broadcast it (when enabled, the local Keybase is not accessible)
      --effective-until timestamp (RFC 3339)   end of the window, exclusive, RFC 3339 in whole seconds (unset: the onboarding expiration)
      --fee-granter string                     Fee granter grants fees for the transaction
      --fee-payer string                       Fee payer pays fees for the transaction instead of deducting from the signer
      --fees string                            Fees to pay along with transaction; eg: 10uatom
      --from string                            Name or address of private key with which to sign
      --gas string                             gas limit to set per-transaction; set to "auto" to calculate sufficient gas automatically. Note: "auto" option doesn't always report accurate results. Set a valid coin value to adjust the result. Can be used instead of "fees". (default 200000)
      --gas-adjustment float                   adjustment factor to be multiplied against the estimate returned by the tx simulation; if the gas limit is set manually this flag is ignored (default 1)
      --gas-prices string                      Gas prices in decimal format to determine the transaction fee (e.g. 0.1uatom)
      --generate-only                          Build an unsigned transaction and write it to STDOUT (when enabled, the local Keybase only accessed when providing a key name)
  -h, --help                                   help for validate-onboarding
      --issuance-fees uint                     agreed issuance fees of the entry, in the schema's pricing asset
      --keyring-backend string                 Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                     The client Keyring directory; if omitted, the default 'home' directory will be used
      --ledger                                 Use a connected Ledger device
      --node string                            <host>:<port> to CometBFT rpc interface for this chain (default "tcp://localhost:26657")
      --note string                            Note to add a description to the transaction (previously --memo)
      --offline                                Offline mode (does not allow any online functionality)
      --onboarding-summary-digest string       SRI digest of the onboarding summary, in the digest algorithm of the schema
  -o, --output string                          Output format (text|json) (default "json")
  -s, --sequence uint                          The sequence number of the signing account (offline mode only)
      --sign-mode string                       Choose sign mode (direct|amino-json|direct-aux|textual), this is an advanced feature
      --timeout-duration duration              TimeoutDuration is the duration the transaction will be considered valid in the mempool. The transaction's unordered nonce will be set to the time of transaction creation + the duration value passed. If the transaction is still in the mempool, and the block time has passed the time of submission + TimeoutDuration, the transaction will be rejected.
      --timeout-height uint                    DEPRECATED: Please use --timeout-duration instead. Set a block timeout height to prevent the tx from being committed past a certain height
      --tip string                             Tip is the amount that is going to be transferred to the fee payer on the target chain. This flag is only valid when used with --aux, and is ignored if the target chain didn't enable the TipDecorator
      --unordered                              Enable unordered transaction delivery; must be used in conjunction with --timeout-duration
      --validation-fees uint                   agreed validation fees of the entry, in the schema's pricing asset
      --verification-fees uint                 agreed verification fees of the entry, in the schema's pricing asset
  -y, --yes                                    Skip tx broadcasting prompt confirmation
```

### `withdraw-onboarding-request`

```text
[MOD-AC-MSG-6] The escrow returns to the account that funded it.

Usage:
  veranad tx ac withdraw-onboarding-request [corporation] [id] [flags]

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
  -h, --help                        help for withdraw-onboarding-request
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

## veranad query ac

### `beneficiaries`

```text
[MOD-AC-QRY-4] The entries paid by an issuance (--issuer-accreditation-id or --issuer-vs-id) or, with --verification, by a presentation (plus --verifier-accreditation-id or --verifier-vs-id, none for a verifiable user agent), ordered by id.

Usage:
  veranad query ac beneficiaries [schema-id] [flags]

Flags:
      --grpc-addr string                 the gRPC endpoint to use for this chain
      --grpc-insecure                    allow gRPC over insecure channels, if not the server must use TLS
      --height int                       Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                             help for beneficiaries
      --issuer-accreditation-id uint     the issuer's ISSUER entry for the schema, in any state
      --issuer-vs-id uint                the issuer's service entry, when it holds no active ISSUER entry for the schema
      --keyring-backend string           Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string               The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                        Do not indent JSON output
      --node string                      <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string                    Output format (text|json) (default "text")
      --verification                     a presentation; an issuance without it
      --verifier-accreditation-id uint   the verifier's active VERIFIER entry for the schema
      --verifier-vs-id uint              the verifier's service entry, when it holds no active VERIFIER entry for the schema
```

### `get`

```text
[MOD-AC-QRY-2]

Usage:
  veranad query ac get [id] [flags]

Flags:
      --grpc-addr string         the gRPC endpoint to use for this chain
      --grpc-insecure            allow gRPC over insecure channels, if not the server must use TLS
      --height int               Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                     help for get
      --keyring-backend string   Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string       The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                Do not indent JSON output
      --node string              <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
  -o, --output string            Output format (text|json) (default "text")
```

### `list`

```text
[MOD-AC-QRY-1] Entries of the service entry, optionally of one schema and role, ordered by id. --only-valid keeps the active ones.

Usage:
  veranad query ac list [vs-id] [flags]

Flags:
      --grpc-addr string                                                                                                    the gRPC endpoint to use for this chain
      --grpc-insecure                                                                                                       allow gRPC over insecure channels, if not the server must use TLS
      --height int                                                                                                          Use a specific height to query state at (this can error if the node is pruning state)
  -h, --help                                                                                                                help for list
      --keyring-backend string                                                                                              Select keyring's backend (os|file|kwallet|pass|test|memory) (default "os")
      --keyring-dir string                                                                                                  The client Keyring directory; if omitted, the default 'home' directory will be used
      --no-indent                                                                                                           Do not indent JSON output
      --node string                                                                                                         <host>:<port> to CometBFT RPC interface for this chain (default "tcp://localhost:26657")
      --only-valid                                                                                                          
  -o, --output string                                                                                                       Output format (text|json) (default "text")
      --response-max-size uint32                                                                                            
      --role AccreditationRole (unspecified | issuer | verifier | issuer-grantor | verifier-grantor | ecosystem | holder)    (default unspecified)
      --schema-id uint
```

### `params`

```text
Shows the parameters of the module

Usage:
  veranad query ac params [flags]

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
