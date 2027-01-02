---
title: Revoke, slash and repay
description: "When and how an ecosystem revokes or slashes an accreditation, what it does to the participant's credentials, and repayment."
sidebar_position: 41
persona: ecosystem-builder
surface: frontend
verified_on: 2026-10-14 (testnet v0.10.6, frontend 0.18)
---

# Revoke, slash and repay

Your governance framework says what a participant must do and what happens when it does not. The registry gives you two instruments.

## Revoke

You can revoke an active accreditation if your corporation is one of these:

- the corporation of an active ancestor in the tree;
- the ecosystem's controller;
- the corporation that owns the accreditation.

The entry stops counting at once, and the agent's VS operator authorization for it is removed. The chain does not revoke the entries below it: revoke those one by one. A VS Agent removes the ECS credentials it issued to itself when its issuer entry is revoked or slashed.

Participant card, **Revoke Participant**. The confirmation dialog warns that it cannot be undone.

<Screenshot name="participants/revoke-modal" alt="The confirmation dialog of Revoke Participant" />

## Slash

An active ancestor's corporation or the ecosystem's controller can slash an accreditation, also after it expired or was revoked. Owning the accreditation does not give the right to slash it.

A slash burns the amount you choose from the participant corporation's trust deposit, up to the deposit recorded on that accreditation, less what is already slashed and not repaid. The accreditation stops counting at once. While the slash is unpaid, that corporation cannot apply for, renew or self-create an accreditation in your ecosystem.

It is irreversible and public. Your governance framework should state the process: assess harm, give the participant a chance to make amends, then slash. Participant card, **Slash Deposit**: the amount in VNA and the reason. The reason is recorded in the transaction event. The confirmation dialog simulates the transaction, so an amount the chain would refuse is shown before you sign.

<Screenshot name="participants/slash-modal" alt="The Slash Deposit dialog" />

## Repay

The participant's corporation repays the whole unpaid amount from the participant card, **Repay Slashed Deposit**. The corporation must hold the whole amount in its balance. It goes into its trust deposit, using any free credit there first (so less may leave the balance), and the block on new accreditations is lifted.

Repaying does not restore the accreditation. It stays `REPAID` and never becomes active again. To come back, the corporation applies for a new one, and declares the VS operator again.

A slash of the corporation's own trust deposit by network governance is different: it is repaid from the Corporation page, **Trust Deposit**, **Repay Slashed Deposit**. V4 trust deposits are not withdrawable.

<Screenshot name="corporation/tab-trust-deposit" alt="The Trust Deposit tab of a corporation" />

## Verify

See the [participant states](./31-root-participants-grantors.md#participant-states).

```bash
curl -s https://idx.testnet.verana.network/v4/participant/get/<id> | jq '.participant | {participant_state, revoked, slashed_deposit, repaid_deposit}'
```

Specification: VPR v4, `MOD-PP-MSG-9`, `MOD-PP-MSG-12`, `MOD-PP-MSG-13`.
