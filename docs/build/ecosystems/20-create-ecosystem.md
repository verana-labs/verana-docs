---
title: Create an ecosystem and publish its governance framework
description: "The ecosystem entry: DID, language, governance framework version one, activation, later versions, archiving."
sidebar_position: 20
persona: ecosystem-builder
surface: frontend
verified_on: 2026-10-14 (testnet v0.10.6, frontend 0.18)
---

# Create an ecosystem and publish its governance framework

## Prerequisites

- A corporation with an operator authorization covering the ecosystem and governance framework messages, or members ready to vote.
- The ecosystem's DID: the DID of its [anchor agent](./21-ecosystem-anchor.md), deployed and trusted.
- The ecosystem governance framework version one, published at a stable URL. The Verana Council's [Template EGF](https://github.com/verana-labs/verana-council-gov/tree/main/template-egf) is a scaffold for writing it, and the [ECS ecosystem's framework](https://github.com/verana-labs/verana-council-gov/tree/main/ecs-egf) is a worked example; see the [builder's path](./00-path.md).

## Steps

1. **Ecosystems** page, **Create Ecosystem**. Enter the DID, the primary language, and the governance framework document URL; the frontend computes its digest before you sign. **Confirm**, review the cost in the confirmation dialog, sign (or propose).

<Screenshot name="ecosystems/create-form" alt="The Create Ecosystem form" />

2. The frontend opens the new ecosystem. Its tabs show the basic information and the configuration actions (**Overview**), the governance framework with version one active (**Governance**) and the empty schema list (**Credential Schemas**).

<Screenshot name="ecosystems/detail" alt="A new ecosystem page" />

3. **Later versions**: on the **Governance** tab, **Add New EGF Document** for the next version, one per language, then **Increase Active EGF**. The active version is frozen; participants are bound by it.

<Screenshot name="ecosystems/egf-add-form" alt="The form to add an ecosystem governance framework document" />

4. **Edit Configuration**, on **Overview**, makes the DID editable in place if the anchor moves: the ecosystem's DID can be updated by its controller.

<Screenshot name="ecosystems/edit-config" alt="The Edit Configuration form of an ecosystem" />

5. **Archive** when the ecosystem retires, **Unarchive** to bring it back. Only the controlling corporation can do either. Read [what archiving does](#archiving) first.

The **Ecosystems** page lists the ecosystems your corporation owns or joined, with their schemas and figures.

<Screenshot name="ecosystems/list" alt="The Ecosystems page listing the corporation's ecosystem" />

## Archiving

Archiving puts a flag and a date on the ecosystem entry. It does not delete anything.

- The entry, its governance framework, its schemas and its accreditations stay on the registry and stay readable.
- The frontend marks the ecosystem **Archived**, and **Discover & Join** turns off its **Join** buttons.
- When the indexer resolves the ecosystem's DID, it leaves archived ecosystems out unless the request asks for them.
- VS Agent 2.1.0 stops offering the ecosystem's schemas over OpenID4VC. A running agent can go on offering them until it restarts.

:::warning
Archiving does not close the ecosystem on the chain. The chain does not check the flag when someone joins, renews, or records an issuance or a verification. To stop an accreditation, [revoke it](./41-revoke-slash-repay.md) or set its end date.
:::

A credential schema has the same **Archive** action, with the same limit.

## Verify

```bash
curl -s 'https://idx.testnet.verana.network/v4/ecosystem/get/<id>?gf_data=all' | jq '.ecosystem | {id, did, active_version, versions}'
```

The [trust graph](https://search.testnet.verana.network) lists the ecosystem once the indexer has resolved its DID.

## Next

- [Run the ecosystem anchor](./21-ecosystem-anchor.md), then [define credential schemas](./30-credential-schemas.md).
- Specification: VPR v4, `MOD-ES-MSG-1` to `MOD-ES-MSG-3`, Governance Framework module; Frontend v4, `VFE-PAGE-ES`.
