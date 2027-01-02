---
title: Join testnet
description: "Run a full node on the Verana testnet: sync from genesis with cosmovisor."
persona: operator
surface: cli
verified_on: pending
---

# Join Verana Testnet

You run a full node that follows `vna-testnet-1`.

:::warning No snapshot yet
There is no snapshot or state sync to start from. Your node replays every block since genesis. This takes hours, and longer as the chain grows.

You cannot start with the newest version. You start with `v0.10.6` and change binaries at set points. A new node started with `v0.10.8` stops at block 2 with `wrong Block.Header.AppHash`.
:::

| From block | Binary |
|---|---|
| 1 (genesis) | `v0.10.6` |
| 219020 (governance upgrade `v0.10.7`) | `v0.10.7`, see [step 7](#7-switch-to-v0107) |
| 709500 | `v0.10.8`, see [step 8](#8-switch-to-v0108) |

## Goal

Your node has caught up with testnet and runs under `systemd` with [cosmovisor](https://github.com/cosmos/cosmos-sdk/tree/main/tools/cosmovisor), which switches binaries at upgrades.

## Prerequisites

- A Linux server, `amd64` or `arm64`, with glibc 2.34 or later (Ubuntu 22.04 or later). See the [sizing](../13-node-on-a-cloud-vm.md).
- Outbound access to port 26656 of the peers.
- Its own public IP address. A testnet sentry accepts only one connection per IP.

## Steps

### 1. Install the tools

```bash
sudo apt update
sudo apt install -y curl jq

export ARCH=$(dpkg --print-architecture)   # amd64 or arm64

mkdir -p ~/verana-bin/cosmovisor && cd ~/verana-bin/cosmovisor
BASE=https://github.com/cosmos/cosmos-sdk/releases/download/cosmovisor%2Fv1.7.3
curl -fLO $BASE/cosmovisor-v1.7.3-linux-$ARCH.tar.gz
curl -fsL $BASE/SHA256SUMS-cosmovisor-v1.7.3.txt | grep "linux-$ARCH" | sha256sum -c -
tar -xzf cosmovisor-v1.7.3-linux-$ARCH.tar.gz cosmovisor
sudo cp cosmovisor /usr/local/bin/
cd ~
```

The checksum line must print `OK`.

### 2. Download the binaries

```bash
for V in v0.10.6 v0.10.7 v0.10.8; do
  mkdir -p ~/verana-bin/$V && cd ~/verana-bin/$V
  BASE=https://github.com/verana-labs/verana-node/releases/download/$V
  curl -fLO $BASE/veranad-linux-$ARCH
  curl -fsL $BASE/md5sums.txt | grep "veranad-linux-$ARCH\$" | sed 's|binaries/||' | md5sum -c -
  chmod +x veranad-linux-$ARCH
done
cd ~
export V6=~/verana-bin/v0.10.6/veranad-linux-$ARCH
export V7=~/verana-bin/v0.10.7/veranad-linux-$ARCH
export V8=~/verana-bin/v0.10.8/veranad-linux-$ARCH
```

All three checksum lines must print `OK`.

### 3. Initialize the node

Replace `my-node` with the public name of your node.

```bash
export CHAIN_ID=vna-testnet-1
export PEERS="042007ba90215c51b9c91e8020e700be29f59e6d@sentry1.testnet.verana.network:26656,ee2f079c23f2bacd63e9f6cfe56fe41533452e74@sentry2.testnet.verana.network:26656,a9b9520cf7826f4ddd02c91a8623ae239440eee2@sentry3.testnet.verana.network:26656"

$V6 init my-node --chain-id $CHAIN_ID

curl -fsL -o ~/.verana/config/genesis.json \
  https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/$CHAIN_ID/config/genesis.json
$V6 genesis validate

sed -i 's|^minimum-gas-prices = .*|minimum-gas-prices = "0.0025uvna"|' ~/.verana/config/app.toml
sed -i "s|^persistent_peers = .*|persistent_peers = \"$PEERS\"|" ~/.verana/config/config.toml
```

`genesis validate` says that the file is a valid genesis file.

### 4. Set up cosmovisor

```bash
export DAEMON_NAME=veranad
export DAEMON_HOME=$HOME/.verana

cosmovisor init $V6
cosmovisor add-upgrade v0.10.7 $V7
```

You now have this layout. The directory name `v0.10.7` must match the upgrade name on chain exactly.

```text
~/.verana/cosmovisor/
├── current -> genesis
├── genesis/bin/veranad              (v0.10.6)
└── upgrades/v0.10.7/bin/veranad     (v0.10.7)
```

Make `veranad` on your `PATH` point at the binary that cosmovisor runs:

```bash
sudo ln -sfn $HOME/.verana/cosmovisor/current/bin/veranad /usr/local/bin/veranad
veranad version
```

The version is `v0.10.6`.

### 5. Create the service

```bash
sudo tee /etc/systemd/system/veranad.service > /dev/null <<EOF
[Unit]
Description=Verana node (cosmovisor)
After=network-online.target
Wants=network-online.target

[Service]
User=$USER
Environment=DAEMON_NAME=veranad
Environment=DAEMON_HOME=$HOME/.verana
Environment=DAEMON_ALLOW_DOWNLOAD_BINARIES=false
Environment=DAEMON_RESTART_AFTER_UPGRADE=true
Environment=UNSAFE_SKIP_BACKUP=false
ExecStart=/usr/local/bin/cosmovisor run start --home $HOME/.verana
Restart=always
RestartSec=3
LimitNOFILE=65535

[Install]
WantedBy=multi-user.target
EOF
```

| Variable | Effect |
|---|---|
| `DAEMON_ALLOW_DOWNLOAD_BINARIES=false` | Cosmovisor runs only binaries that you placed yourself |
| `DAEMON_RESTART_AFTER_UPGRADE=true` | The node restarts with the new binary |
| `UNSAFE_SKIP_BACKUP=false` | Cosmovisor copies `data/` before each switch that it makes. Keep enough free disk for one copy. |

### 6. Open the P2P port and start

```bash
sudo ufw allow OpenSSH
sudo ufw allow 26656/tcp
sudo ufw enable

sudo systemctl daemon-reload
sudo systemctl enable --now veranad
journalctl -u veranad -f
```

The RPC port 26657 listens on `localhost` only and the REST API is off. Do not open them unless you mean to serve others.

### 7. Switch to `v0.10.7`

At height 219020 the node stops with `UPGRADE "v0.10.7" NEEDED at height: 219020`, and `systemd` restarts it again and again. A node that is catching up exits before cosmovisor can switch the binary, so you switch it yourself:

```bash
sudo systemctl stop veranad

cd ~/.verana/cosmovisor
ln -sfn upgrades/v0.10.7 current
cp ../data/upgrade-info.json upgrades/v0.10.7/
cd ~

sudo systemctl start veranad
veranad version
```

The version is `v0.10.7` and the height rises past 219020. The `cp` line records the upgrade as done, so that cosmovisor does not repeat it.

### 8. Switch to `v0.10.8`

Testnet moved to `v0.10.8` without a governance upgrade, so the chain does not tell your node when to switch. You set the height yourself, once `current` points to `upgrades/v0.10.7`:

```bash
export DAEMON_NAME=veranad
export DAEMON_HOME=$HOME/.verana
export V8=~/verana-bin/v0.10.8/veranad-linux-$(dpkg --print-architecture)

cosmovisor add-upgrade v0.10.8 $V8 --upgrade-height 709500 --force
```

It prints `v0.10.8 upgrade binary will switch at height 709500`. This time the node keeps running, so cosmovisor makes the switch itself: a few blocks after that height it backs up the data, switches and restarts the node.

- **`--force` is required.** Without it the command stops with `file already exists`, because step 7 left an `upgrade-info.json`.
- **Not earlier than step 7.** The governance upgrade overwrites the height that you set before it.
- **Any height from 669971 to 741000 works.** Blocks 669971 to 741241 hold no transactions, so both versions compute the same state. The range ends earlier because the switch comes a few blocks late. Outside those blocks the two versions can disagree and your node stops.
- **Keep the RPC port.** Cosmovisor reads the height with `veranad status`. If you changed the RPC port in `config.toml`, set the same one as `node` in `~/.verana/config/client.toml`, or the switch does not happen.

## Verify

```bash
veranad status | jq .sync_info
curl -s https://rpc.testnet.verana.network/status | jq -r '.result.sync_info.latest_block_height'
```

Your node has caught up when `catching_up` is `false` and `latest_block_height` is close to the height of the public node.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `wrong Block.Header.AppHash` at block 2 | The node started with a newer binary than `v0.10.6` | Stop the service, put `v0.10.6` in `cosmovisor/genesis/bin/veranad`, run `veranad comet unsafe-reset-all`, start again |
| `UPGRADE "v0.10.7" NEEDED` and the node restarts in a loop | Normal at height 219020 while the node catches up | Do [step 7](#7-switch-to-v0107) |
| The height stops rising at 741242 or later, with `wrong Block.Header.LastResultsHash` or `wrong Block.Header.AppHash`. Peers drop | The node still runs `v0.10.7` | [Recover from a late switch](#recover-from-a-late-switch) |
| No peers | Another node connects from your IP, or port 26656 is blocked outbound | Use one IP per node and check your firewall |
| `peer is not sending us data fast enough` | A peer is slow and the node drops it | Nothing, while the height keeps rising |

:::caution
`unsafe-reset-all` deletes the chain data and resets the signing state. Never run it on a validator that has already signed blocks.
:::

The `--unsafe-skip-upgrades` flag skips the data migration of an upgrade. It does not fix a sync problem.

### Recover from a late switch

`veranad rollback` undoes the last block. Select `v0.10.8` before you start again, or the old binary repeats the same block:

```bash
sudo systemctl stop veranad
veranad rollback

export DAEMON_NAME=veranad
export DAEMON_HOME=$HOME/.verana
export V8=~/verana-bin/v0.10.8/veranad-linux-$(dpkg --print-architecture)
cosmovisor add-upgrade v0.10.8 $V8 --upgrade-height 709500 --force

cd ~/.verana/cosmovisor
ln -sfn upgrades/v0.10.8 current
cp ../data/upgrade-info.json upgrades/v0.10.8/
cd ~

sudo systemctl start veranad
```

## Optional settings

To keep less history state, edit `~/.verana/config/app.toml` and restart:

```toml
pruning = "custom"
pruning-keep-recent = "100"
pruning-interval = "10"
```

To serve the REST API on `localhost:1317`:

```bash
sed -i '/^\[api\]/,/^\[/ s/^enable = false/enable = true/' ~/.verana/config/app.toml
sudo systemctl restart veranad
```

## Next

- [Join as a validator](./60-join-validator.md).
- [Sentry architecture](./70-sentry-architecture.md).
- Before the next upgrade, add its binary: `cosmovisor add-upgrade <upgrade-name> <path-to-binary>`, with `DAEMON_NAME` and `DAEMON_HOME` set. See [governance and upgrades](../governance/10-proposals.md).
