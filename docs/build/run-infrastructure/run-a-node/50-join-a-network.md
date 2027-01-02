---
title: Join a network
description: "Run a full node of an existing Verana v5 chain, and keep it running with cosmovisor."
persona: operator
surface: cli
verified_on: pending
---

# Join a network

You run a full node that follows a chain someone else started.

:::info Unreleased
There is no public v5 network yet, so there is no genesis file, peer list or endpoint to download. The steps below are what you will do when a v5 network opens. You can practise them today against your own [local chain](./20-local-node-isolated.md).
:::

## Goal

Your node has the same blocks as the network and keeps following it.

## Prerequisites

From the operators of the network:

- the chain id,
- the genesis file,
- the persistent peers, as a list of `id@host:port`,
- the node version at genesis, and any upgrade since then.

On your side:

- [the `veranad` binary](./12-prerequisites.md#1-build-the-binary) of that version,
- a server with its own disk and port 26656. See [node on a cloud VM](../13-node-on-a-cloud-vm.md).

For practice, the genesis file of your local chain is `~/genesis.json` and its peer is `<node-id>@127.0.0.1:26656`. Get the node id on that chain with `veranad comet show-node-id`.

## Steps

### 1. Initialize the node

```bash
export CHAIN_ID=<chain-id>
export PEERS=<id@host:port,id@host:port>
export NODE_HOME=$HOME/.verana

veranad init my-node --chain-id $CHAIN_ID --home $NODE_HOME
cp <genesis-file> $NODE_HOME/config/genesis.json
veranad genesis validate --home $NODE_HOME
```

To practise on the machine that runs the local chain, use another folder, such as `NODE_HOME=$HOME/.verana-full`, and other ports:

```bash
sed -i.bak -e 's/:26656"/:27456"/' -e 's/:26657"/:27457"/' -e 's/:6060"/:6888"/' \
  -e 's/^allow_duplicate_ip = false/allow_duplicate_ip = true/' $NODE_HOME/config/config.toml
sed -i.bak -e 's/:9090/:9990/' -e 's/:1317/:1999/' $NODE_HOME/config/app.toml
```

### 2. Set the peers

Set them after any port change:

```bash
sed -i.bak "s|^persistent_peers = \".*\"|persistent_peers = \"$PEERS\"|" $NODE_HOME/config/config.toml
```

You do not set a gas price. A v5 network has one gas price, and a node applies no minimum of its own.

### 3. Start and catch up

```bash
veranad start --home $NODE_HOME
```

The node replays the chain from genesis. If the network had upgrades, it stops at each upgrade height until you give it the next binary. See [pass an old upgrade](#5-pass-an-old-upgrade-while-catching-up).

### 4. Run it under cosmovisor

On a server, use [cosmovisor](https://github.com/cosmos/cosmos-sdk/tree/main/tools/cosmovisor). It switches binaries when a running node reaches an upgrade. The commands use `NODE_HOME` from step 1. In a new shell, set it again.

```bash
go install cosmossdk.io/tools/cosmovisor/cmd/cosmovisor@v1.7.3
sudo cp "$(go env GOPATH)/bin/cosmovisor" /usr/local/bin/

export DAEMON_NAME=veranad
export DAEMON_HOME=$NODE_HOME
cosmovisor init "$(which veranad)"
```

`cosmovisor init` takes the binary of the genesis version. For each later upgrade, add its binary under the exact upgrade name:

```bash
cosmovisor add-upgrade <upgrade-name> <path-to-binary>
```

Create the service:

```bash
sudo tee /etc/systemd/system/veranad.service > /dev/null <<UNIT
[Unit]
Description=Verana node (cosmovisor)
After=network-online.target
Wants=network-online.target

[Service]
User=$USER
Environment=DAEMON_NAME=veranad
Environment=DAEMON_HOME=$NODE_HOME
Environment=DAEMON_ALLOW_DOWNLOAD_BINARIES=false
Environment=DAEMON_RESTART_AFTER_UPGRADE=true
Environment=UNSAFE_SKIP_BACKUP=false
ExecStart=/usr/local/bin/cosmovisor run start --home $NODE_HOME
Restart=always
RestartSec=3
LimitNOFILE=65535

[Install]
WantedBy=multi-user.target
UNIT

sudo systemctl daemon-reload
sudo systemctl enable --now veranad
journalctl -u veranad -f
```

With `UNSAFE_SKIP_BACKUP=false`, cosmovisor copies `data/` before each switch that it makes. Keep enough free disk for one copy.

Without `systemd`, such as on your local chain, stop the node and start it from the same shell with `cosmovisor run start --home $NODE_HOME`.

### 5. Pass an old upgrade while catching up

A node that is catching up exits at an upgrade height before cosmovisor can switch the binary. The log shows `UPGRADE "<upgrade-name>" NEEDED`, and `systemd` restarts the node in a loop. The same happens to any node that reaches an upgrade height without the new binary. Add the binary with `cosmovisor add-upgrade` as above, then switch by hand:

```bash
sudo systemctl stop veranad

cd ~/.verana/cosmovisor
ln -sfn upgrades/<upgrade-name> current
cp ../data/upgrade-info.json upgrades/<upgrade-name>/
cd ~

sudo systemctl start veranad
```

The `cp` line records the upgrade as done, so that cosmovisor does not repeat it. Do this once for each old upgrade. A node that has caught up, and has the new binary before the height, switches by itself.

## Verify

```bash
veranad status --node tcp://localhost:26657 | jq '{network: .node_info.network, sync: .sync_info}'
```

For the practice node, use port 27457. The node has caught up when `catching_up` is `false` and `latest_block_height` is close to that of the network.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| No peers | Wrong peer id or address, or port 26656 is blocked | Check `persistent_peers` and your firewall |
| `auth failure: conn.ID ... mismatch` | The peer address answers with another node id | Correct the id and the port of the peer |
| `UPGRADE "..." NEEDED` and the node restarts in a loop | The node was catching up, or had no binary for the upgrade at its height | Check `cosmovisor/upgrades/<name>/bin/veranad`, then [switch by hand](#5-pass-an-old-upgrade-while-catching-up) |

:::caution
`veranad comet unsafe-reset-all` deletes the chain data and resets the signing state. Never run it on a validator that has signed blocks.
:::

## Next

- [Become a validator](./60-join-validator.md).
- [Sentry architecture](./70-sentry-architecture.md).
