---
title: Glossary
description: The v4 vocabulary of Verana, in plain words.
---

# Glossary

**A2A (Agent2Agent).** A protocol between AI agents. A Verifiable Service can declare an A2A endpoint in its DID Document.

**Accreditation.** The audience word for a participant entry: an ecosystem's recognition that a corporation may act in a role (issuer, verifier, grantor, holder) for one credential schema, between two dates.

**Active participant.** A participant entry whose effective window contains now and that is neither revoked nor slashed. Only an active entry lets its owner act. In trust resolution, an entry that has since expired still covers what was issued during its window; a revoked or slashed one does not.

**AnonCreds.** A private credential format with selective disclosure and unlinkable presentations, exchanged over DIDComm. ECS User Agent and ECS Badge use it.

**Applicant.** The corporation (through its operator or its agent) that starts an onboarding process to obtain a participant entry.

**Corporation.** The actor of the registry: a legal or organizational entity, realized on chain as a group of accounts with a decision policy. Its policy address signs for it, directly through proposals or through authorized operators. It controls zero or more ecosystems and owns zero or more participant entries.

**Corporation governance framework (CGF).** The versioned documents that govern a corporation itself: who it is, how it decides, who may sign for it. Version one is anchored when the corporation is created. The Verana Council publishes a [Template CGF](https://github.com/verana-labs/verana-council-gov/tree/main/template-cgf).

**Credential schema.** A registry entry owned by an ecosystem: a JSON schema plus the policy that governs it (onboarding modes per role, validity periods, pricing asset, digest algorithm). Immutable except for the validity periods.

**Decision policy.** The rule that says when a proposal of a corporation's group passes, for example a threshold of member weight and a voting period.

**Delegable message.** A transaction executed on behalf of a corporation by an authorized operator. Most registry messages are delegable.

**Devnet, testnet, mainnet.** The Verana networks. Devnet is for integration work, testnet for building and demonstrating, mainnet for production. Mainnet is not live yet.

**DID (decentralized identifier).** An identifier that resolves to a DID Document. Verana services use `did:webvh` or `did:web`.

**DID Document.** The document a DID resolves to: keys, service endpoints and linked presentations.

**DIDComm.** The messaging protocol over which Verifiable Services and wallets connect, exchange credentials and run flows. The mandatory bootstrap channel of a Verifiable Service.

**Digest.** A content hash anchored on chain with its block time. Used to give a W3C credential an objective issuance time, and to prove a document existed unchanged.

**Ecosystem.** A registry entry controlled by a corporation: a DID, a governance framework, credential schemas, and the tree of participants accredited for them. The Verana word for what other communities call a trust registry.

**Ecosystem governance framework (EGF).** The versioned documents that state the rules of an ecosystem: who may join, how, at what price, what is slashed. The Verana Council publishes a [Template EGF](https://github.com/verana-labs/verana-council-gov/tree/main/template-egf); the ECS ecosystem's framework is the worked example.

**ECS ecosystem.** The ecosystem that publishes the five Essential Credential Schemas on a network and accredits their issuers. Its DID is the trust root of the identity credentials (Service, Organization, Persona) behind every Proof-of-Trust.

**Essential Credential Schemas (ECS).** Service, Organization, Persona, User Agent, Badge: the five schemas that make a minimum trust resolution possible.

**Exchange rate.** A governance-controlled on-chain rate between two assets, used at transaction time to value amounts priced in trust units, fiat or another coin in the native coin.

**Faucet.** The service that hands out free coins on testnet and devnet.

**Fee grant.** Authorization for an operator or an agent to pay transaction fees from the corporation's account, bounded by message types, amounts and periods.

**Frontend.** The web application where people manage a corporation and use the registry.

**Governance framework.** The versioned documents that state the rules of a corporation or an ecosystem, anchored on chain by URL and digest.

**Grantor (issuer grantor, verifier grantor).** An ecosystem operator accredited to onboard issuers or verifiers for a schema, so the ecosystem does not validate every applicant itself.

**Holder.** The entity that holds a credential. For some schemas holders have a participant entry (so the issuer can track and revoke); for permissionless schemas they do not.

**Indexer.** The service that replays the chain, resolves DIDs, evaluates trust and serves queries, subscriptions and the TRQP endpoint. In v4 it includes trust resolution.

**Issuer.** A participant accredited to issue credentials of one credential schema.

**Linked verifiable presentation.** A presentation published at a URL and declared in a DID Document, so anyone resolving the DID finds the credentials the controller chose to make public.

**MCP server (Verana).** The server that exposes the registry, the graph and a VS Agent to AI agents as Model Context Protocol tools.

**Network Governance Framework.** The rules every corporation and ecosystem on the network must respect, maintained by the Verana Council. It is a draft until ratified.

**Onboarding modes.** How a role is obtained for a schema: `OPEN` (self-create), `ECOSYSTEM_ONBOARDING_PROCESS` (the ecosystem validates), `GRANTOR_ONBOARDING_PROCESS` (a grantor validates); for holders, `ISSUER_ONBOARDING_PROCESS` or `PERMISSIONLESS`.

**Onboarding process.** The applicant and validator interaction that turns a pending participant entry into a validated one: on-chain start, off-chain evidence over vt-flow, on-chain validation.

**OpenID4VC.** The OpenID protocols for issuing (OpenID4VCI) and presenting (OpenID4VP) credentials.

**Operator.** An account a corporation has authorized to sign specific message types on its behalf.

**Participant entry.** The registry record of an accreditation: corporation, DID, schema, role, validator, effective window, fees, onboarding state, deposit. The audience says accreditation; the protocol says participant.

**Participant session.** The on-chain record of a credential issuance or verification that triggers pay-per-issuance or pay-per-verification fees.

**Participant tree.** The validator chain of a schema: ecosystem root, grantors, issuers and verifiers, holders.

**Pay-per-issuance and pay-per-verification fees.** The fees a schema's participants charge for each issuance or verification, settled through a participant session.

**Personal wallet.** An app where a person holds credentials. On Verana it acts as a Verifiable User Agent.

**Playground.** The testnet demo site with stories, demo services and wallets to try.

**Policy address.** The on-chain account of a corporation. It is controlled by the group's decision policy, not by a single key.

**Pricing asset.** The unit a schema prices its fees in: the native coin or another on-chain coin (`COIN`), trust units (`TU`), or a fiat currency settled off chain (`FIAT`). Trust deposits are always in the native coin.

**Proof-of-Trust.** What a wallet or service shows about a DID after trust resolution: trust status, the service, who operates it, the other credentials it presents, and the chain behind each.

**Repayment.** The payment of a slashed amount, which restores the corporation's trust deposit. After a slash by network governance it is new coin. After a slash by an ecosystem, free credit in the trust deposit is used first.

**SD-JWT VC.** A credential format with selective disclosure, used with OpenID4VC.

**Slashing.** The burning of part of a trust deposit for breaking the rules, decided by an ecosystem (or a validator above the entry) or by network governance.

**TRQP.** The ToIP Trust Registry Query Protocol, served by the indexer: authorization and recognition queries about corporations, ecosystems and credential schemas.

**Trust deposit.** The per-corporation stake that grows with fees paid or received and with onboarding, and cannot be withdrawn in v4. It can earn yield that the corporation reclaims, and it can be slashed by an ecosystem or by network governance.

**Trust graph.** The query layer over the indexed network: faceted search and traversal queries over DIDs, ecosystems, corporations, schemas and endpoints.

**Trust resolution.** The recursive verification of a DID: its linked presentations, each credential, each VTJSC, the issuer's accreditation at the right time, then the issuer itself, down to the ecosystem DID.

**Trust unit (TU).** A value-stable unit of account for fees, converted to the native coin at transaction time. Not a token.

**Trust verdict.** The answer of trust resolution for a DID: trusted or not, with the time of evaluation and, when one applies, the time it expires.

**Validation fee.** The fee an applicant pays its validator for an onboarding process. The registry holds it in escrow until the entry is validated.

**Validator.** The participant (ecosystem, grantor or issuer) that runs an onboarding process with an applicant and validates its entry.

**Verana Council.** The body of founding organisations meant to govern the network and the ECS ecosystem. Its governance documents are drafts until ratified.

**Verifiable Public Registry (VPR).** The public ledger that holds ecosystems, schemas, participants, deposits and the business model. The Verana network is one.

**Verifiable Service (VS).** A service identified by a resolvable DID whose DID Document presents its Essential Credentials as linked presentations and declares a DIDComm endpoint, and which verifies its peers before serving them.

**Verifiable Trust Credential (VTC).** A credential, in any of the three formats, that references a VTJSC and therefore an ecosystem and a schema on the registry.

**Verifiable Trust JSON Schema Credential (VTJSC).** The credential an ecosystem DID issues about one of its credential schemas, binding the on-chain schema to the ecosystem. Every VTC points at one.

**Verifiable User Agent (VUA).** A wallet, browser or agent acting for a person that resolves trust before connecting and presents a Proof-of-Trust. The specification also requires it to carry an ECS User Agent credential, which is not yet enforced.

**Verifier.** A participant accredited to request and verify credentials of one credential schema.

**Visualizer.** The public, read-only view of the network as a navigable 3D scene.

**VS Agent.** Verana's agent runtime: it holds a service's DID and credentials, speaks DIDComm and OpenID4VC, runs vt-flow, resolves trust, and operates on the registry for its corporation.

**VS operator authorization.** The authorization a corporation gives its agent's account for named participant entries and a limited set of message types, optionally with a fee grant.

**vt-flow.** The DIDComm protocol two agents use to run an onboarding process and to deliver credentials.

**W3C credential.** A credential in the W3C Verifiable Credentials data model. On Verana it is the format of public credentials about services.

**Yield.** The gain a trust deposit can earn from a share of block rewards. Testnet and devnet have no funding for it today.
