# Verana Test Harness

The test harness runs end-to-end journeys against a running chain: create a corporation, grant operator authorizations, create ecosystems, schemas and participants, and check the results. It is in the [`testharness/`](https://github.com/verana-labs/verana-node/tree/v0.10.8/testharness) folder of `verana-node`.

Run it against a local chain only. The journeys use public test mnemonics, and some need the `cooluser` account to be a validator.

## Prerequisites

- A [local node](../20-local-node-isolated.md) started with `./scripts/setup_primary_validator.sh`, still running.
- The `veranad` binary on your `PATH`.

## Setup

In a second terminal, from the `verana-node` folder:

```bash
cd testharness
./scripts/setup_accounts.sh
```

The script adds the test accounts to the `test` keyring. You see one error for `cooluser`, because the node setup script already added it.

Set the variables:

```bash
export HOME_DIR="$HOME/.verana"
export NODE_RPC="http://localhost:26657"
```

| Variable | Default | Meaning |
|---|---|---|
| `HOME_DIR` | `~/.verana` | Folder of the keyring |
| `NODE_RPC` | the client default, a local node | RPC endpoint |
| `ADDRESS_PREFIX` | `verana` | Address prefix |
| `GAS` | `auto` | Gas limit. `auto` estimates it, times 1.5. |
| `FEES` | `750000uvna` | Fee of each transaction |

## Run journeys

Run the suite from the `testharness` folder:

```bash
./scripts/run_all.sh
```

It stops at the first failure. Run one journey by its number:

```bash
go run cmd/main.go 1
```

Journeys write their results to `testharness/journey_results/`. Later journeys read them, so run them in order.

| Numbers | Area |
|---|---|
| 1 to 3 | Corporation and its governance framework |
| 20 to 25, 101, 102, 110 | Ecosystem |
| 201, 202 | Credential schema |
| 301 to 312 | Participant |
| 313, 314 | Fee grants and spend limits |
| 401 | Trust deposit |
| 501 | Digest |
| 601 to 605 | Exchange rate |

`run_all.sh` runs journeys 1 to 312. Then run 501, 313 and 314 one by one, in that order: 313 and 314 spend the coins that 501 needs for its fees. Journey 401 does not pass on `v0.10.8`, because it still queries the trust deposit by address. Journeys 601 to 605 do not pass on this local node: the setup script already creates the exchange rate that 601 tries to create, and 602 to 605 need the results of 601. The list of journeys is in [`testharness/cmd/main.go`](https://github.com/verana-labs/verana-node/blob/v0.10.8/testharness/cmd/main.go).

## Troubleshooting

| Symptom | Fix |
|---|---|
| `connection refused` | Start the node and check `NODE_RPC` |
| `Failed to get account` | Run `./scripts/setup_accounts.sh` and check `HOME_DIR` |
| `Failed to load journeyNNN results` | Run the earlier journey first |
