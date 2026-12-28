---
title: Sanctions
description: "Ecosystem and network slashes, repayment, exclusion, and what happens to credentials issued before."
sidebar_position: 8
---

# Sanctions

A sanction answers a broken rule. There are two kinds of slash, and a separate sanction called exclusion.

```mermaid
flowchart TB
  B["A rule is broken"] --> ES["Ecosystem slash<br/>one participation"]
  B --> NS["Network slash<br/>whole corporation"]
  ES --> D["Debt fixed in fiat, party barred"]
  NS --> D
  D -->|repay| U["Units restored, bar lifted"]
  B --> X["Exclusion<br/>barred until lifted, trust withdrawn"]
```

## Ecosystem slash

The controlling ecosystem, or an active validator above the party, takes a share of the trust units of one participation. The governance framework sets how large a share.

- The units are removed. A debt is recorded in fiat, equal to what was originally paid for them.
- Accreditations of the participation are revoked. A validator revokes only those in its own branch.
- The corporation cannot act in that ecosystem at all until the debt is repaid, not even through its other services.

## Network slash

The council can slash a share of the corporation's whole deposit for breaking the network's rules. The corporation is then barred everywhere: none of its accreditations is active and it receives no new trust units. While this debt is open, ecosystems cannot slash it.

## Barred

A barred party cannot do new things in that ecosystem, or anywhere if the network barred it. Its barred entries receive no fees. It can always repay, and it can leave.

## Repay

You pay the fiat debt in VNA at the current rate, in one payment. The units come back at their value today, not at what you paid. The difference is the penalty. The slash count stays on record.

Continuing the example of [Trust deposit and reputation](./trust-deposit-and-reputation.md): after the second payment you hold about 6.102 TU that cost 5.00 USD.

1. A 50% ecosystem slash removes about 3.051 TU. The debt is 2.50 USD. You keep about 3.051 TU, worth about 2.12 USD.
2. 30 epochs later, you repay when 1 VNA = 0.25 USD (an example). You pay 10 VNA, worth 2.50 USD.
3. The 3.051 TU come back. They are now worth about 2.05 USD.
4. You paid 2.50 USD and got back 2.05 USD of score. A lower VNA price also meant more VNA.

The debt never shrinks while the units do. So waiting does not help.

## Exclusion

Exclusion means: this party is no longer trusted. The ecosystem controller can exclude a participation, with or without a slash. The council can exclude a corporation. A validator above the party cannot. An excluded party stays barred, even after repaying, until the exclusion is lifted.

## What happens to credentials issued before

| Situation | Credentials already issued |
|---|---|
| Slash debt, no exclusion, anchored credential | Stay valid. The issuer was authorised when the credential was dated. |
| Slash debt, no exclusion, credential without a digest | A debt alone withdraws nothing. But the issuer must still be authorised when someone checks. An ecosystem slash revokes accreditations. If the issuer has none left, these credentials fail, unless the schema is open to issuers. |
| Exclusion | Everything the party issued or validated resolves as untrusted, whenever it was done. Entries below an excluded validator are untrusted too. |
| Exclusion lifted | Trust follows the current state again. Entries deleted by a slash are not restored. |

If the sanctioned party is a holder under a schema that records holders, revoking its holder accreditation withdraws trust from the credentials issued under it. An ecosystem slash of that holder participation revokes it too.

An exclusion is like withdrawing a diploma mill's recognition: its old diplomas stop counting. A debt is like an unpaid fine: no new business until it is paid.

## Where next

- [Trust deposit and reputation](./trust-deposit-and-reputation.md)
- Build: [Sanctions](../../build/ecosystems/41-sanctions.md)
- Specification: [Slash participation trust deposit](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-12-slash-participation-trust-deposit), [Trust resolution](https://verana-labs.github.io/verifiable-trust-spec/#tr-trust-resolution)
