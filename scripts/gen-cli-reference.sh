#!/usr/bin/env bash
# Generates docs/reference/cli/veranad/<module>.md from the help output of a v5 veranad binary.
# Usage: scripts/gen-cli-reference.sh <path to veranad> [version label]
set -euo pipefail
BIN="${1:?path to veranad}"
LABEL="${2:-v5 (unreleased)}"
BIN="$(cd "$(dirname "$BIN")" && pwd)/$(basename "$BIN")"
cd "$(dirname "$0")/.."
OUT=docs/reference/cli/veranad
mkdir -p "$OUT"
rm -f "$OUT"/*.md
export HOME
HOME="$(mktemp -d)"
trap 'rm -rf "$HOME"' EXIT

ORDER="ac co cs de di ds ec gf poa td vs xr"
name() {
  case "$1" in
    ac) echo "Accreditation" ;;
    co) echo "Corporation" ;;
    cs) echo "Credential schema" ;;
    de) echo "Delegation" ;;
    di) echo "Digests" ;;
    ds) echo "Distribution" ;;
    ec) echo "Ecosystem" ;;
    gf) echo "Governance framework" ;;
    poa) echo "Validator set" ;;
    td) echo "Trust deposit" ;;
    vs) echo "Verifiable service" ;;
    xr) echo "Exchange rate" ;;
  esac
}

# Command names of one module. A module without commands has no "veranad <kind> <module>" usage line.
subcommands() {
  local help
  help=$("$BIN" "$1" "$2" --help 2>/dev/null || true)
  grep -qE "^  veranad (tx|query) $2 " <<<"$help" || return 0
  sed -n '/^Available Commands/,/^Flags/p' <<<"$help" | awk '/^  [a-z]/ {print $1}'
}

# Help text of one command without the global flags and without local paths.
helptext() {
  "$BIN" "$1" "$2" "$3" --help 2>/dev/null |
    sed -n '/^Global Flags/q;p' |
    sed -e "s|$HOME|\$HOME|g" |
    sed -e :a -e '/^\n*$/{$d;N;ba' -e '}'
}

rows=""
for m in $ORDER; do
  f="$OUT/$m.md"
  n="$(name "$m")"
  tx="$(subcommands tx "$m")"
  q="$(subcommands query "$m")"
  ntx=$(printf '%s' "$tx" | grep -c . || true)
  nq=$(printf '%s' "$q" | grep -c . || true)
  rows+="| $n | [\`$m\`](./$m.md) | $ntx | $nq |"$'\n'
  {
    echo "---"
    echo "title: \"$n ($m)\""
    echo "description: \"veranad commands of the $m module, $LABEL.\""
    echo "---"
    echo
    echo "# $n module (\`$m\`)"
    echo
    echo "Generated from the help output of \`veranad\`, $LABEL, by \`scripts/gen-cli-reference.sh\`. The [message catalog](../../network/message-catalog.md) lists every message of the module and who signs it."
    echo
    if [ -z "$tx" ]; then
      echo "This module has no transaction command. Its messages are sent inside a council proposal."
      echo
    fi
    if [ -z "$q" ]; then
      echo "This module has no query command."
      echo
    fi
    for kind in tx query; do
      if [ "$kind" = tx ]; then subs="$tx"; else subs="$q"; fi
      [ -z "$subs" ] && continue
      echo "## veranad $kind $m"
      echo
      for sc in $subs; do
        echo "### \`$sc\`"
        echo
        echo '```text'
        helptext "$kind" "$m" "$sc"
        echo '```'
        echo
      done
    done
  } >"$f"
  sed -i.bak -e :a -e '/^\n*$/{$d;N;ba' -e '}' "$f" && rm "$f.bak"
  echo "wrote $f"
done

cat >"$OUT/index.md" <<EOT
---
title: veranad command line
sidebar_position: 0
---

# veranad command line

The command line of the Verana node, one page per module. The pages are generated from the help output of \`veranad\`, $LABEL.

Not every message has a command. Council messages, which include every parameter update, are written as JSON and sent inside a council proposal. The [message catalog](../../network/message-catalog.md) shows which messages have a command.

## Common flags

Set the node and the chain id of the network you use:

\`\`\`bash
export NODE=<rpc endpoint>
export CHAIN_ID=<chain id>
\`\`\`

A transaction needs a key, a gas limit and a fee:

\`\`\`bash
veranad tx <module> <command> <arguments> \\
  --from <key> --chain-id \$CHAIN_ID --node \$NODE \\
  --gas <gas limit> --fees <fee>uvna
\`\`\`

The fee is the gas limit multiplied by the network gas price. See [Fees](../../network/fees.md).

A query needs only the node:

\`\`\`bash
veranad query <module> <command> <arguments> --node \$NODE -o json
\`\`\`

The node has no command that lists a whole registry. Lists come from an indexer.

## Modules

| Module | Page | Transaction commands | Query commands |
|---|---|---|---|
${rows%$'\n'}
EOT
echo "wrote $OUT/index.md"
