---
title: Onboarding processes
description: "How a corporation gets an accreditation that needs validation, and where the money goes."
sidebar_position: 4
---

# Onboarding processes

An onboarding process is how you get an accreditation that someone must validate. You are the applicant. The validator is the party above you in the tree: the ecosystem, a grantor or, for holders, an issuer.

```mermaid
sequenceDiagram
  participant A as Applicant
  participant R as Registry
  participant V as Validator
  A->>R: start the onboarding process
  Note over R: entry is pending, money is in escrow
  A->>V: connect over a trusted channel
  V->>A: ask for evidence
  A->>V: forms, documents, checks
  V->>R: validate the onboarding process
  Note over R: escrow is paid out, the window starts
```

## The steps

1. **Start.** You choose the validator and name the service you want accredited. The entry is created as pending. The fee and your deposit part go into escrow.
2. **Talk on the trusted channel.** Your service connects to the validator's service over a channel bound to your identifier. That proves you control it. The validator then asks for what its governance framework requires.
3. **Validate.** The validator records the result on the registry. The accreditation becomes effective and the escrow is paid out. For a holder, the validator then delivers the credential.
4. **Renew.** Before the entry ends, you can start again with the same validator and pay again. The entry stays active while the renewal is pending. The validator must validate before the current end date. After it, you withdraw, get the escrow back and start a new process.
5. **Withdraw.** While the request is pending you can withdraw it. You get the escrow back. A withdrawn first request is deleted. A withdrawn renewal leaves the current entry as it was.

Once an accreditation has been validated, you can also revoke it at any time. If a renewal was pending, its escrow is returned.

You cannot run two pending requests for the same service and role with the same validator. A barred party cannot start or renew. Revoking an entry gives back no money already paid out and no trust units.

## Money example

The validator charges 100 VNA. The network's trust deposit rate is 5%. The schema prices fees in VNA.

| Moment | Applicant | Escrow | Validator |
|---|---|---|---|
| Start | pays 105 VNA | holds 105 VNA | nothing yet |
| Validate | its deposit grows by the value of 5 VNA | empties | receives 95 VNA, deposit grows by the value of 5 VNA |
| Or withdraw | gets 105 VNA back | empties | nothing |

On validation, 10 VNA go to the network's [distribution pool](../network/fees-and-distribution.md). In exchange, both deposits receive [trust units](./trust-deposit-and-reputation.md). Network fees are paid separately and are not returned.

If the schema prices fees in another coin or in fiat, the deposit part is still paid in VNA, and the applicant pays it for both sides. Fiat fees themselves are paid outside the registry.

## Where next

- [The business model](./business-model.md)
- Build: [Join an ecosystem](../../build/ecosystems/35-join-an-ecosystem.md), [Validate applicants](../../build/ecosystems/40-validate-applicants.md)
- Specification: [Start onboarding](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-1-start-onboarding), [Validate onboarding](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-3-validate-onboarding)
