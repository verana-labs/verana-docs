---
title: Glossary
description: "The v5 vocabulary of Verana, in plain words."
---

# Glossary

Definitions are shortened from the [VPR specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/#terminology) and the [Verifiable Trust specification](https://verana-labs.github.io/verifiable-trust-spec/#terminology). The specifications prevail.

| Term | Meaning |
| --- | --- |
| Account | An account on the verifiable public registry. |
| Accreditation (entry) | A grant, for one credential schema, to act as ecosystem root, issuer grantor, verifier grantor, issuer, verifier or holder. |
| Active accreditation | An entry that has started, has not ended, and whose participation and corporation are not barred. |
| Anchoring | Writing the digest of a credential to the registry. A schema declares no digest, a digest, or a revocable digest. |
| Applicant | A corporation that starts an onboarding process. |
| Barred | The state of a participation or corporation whose trust deposit carries an unpaid slash or an exclusion. A barred party cannot act. |
| Corporation | A legal or organisational entity that acts on the registry, through an account that signs for it. It controls ecosystems and holds accreditations. |
| Corporation governance framework (CGF) | The rules of a corporation, which bind it and its delegates. |
| Council | The group of member corporations that governs a registry. |
| Council account | The account that executes what a passed governance proposal of the council carries. |
| Creation fee | A non-refundable fee to create an entry. |
| Credential schema | A registry entry that defines a kind of credential: its attributes, who may issue, verify and hold it, and its business rules. |
| Delegate | An account that a corporation authorizes to sign certain messages on its behalf. |
| Delegate authorization | The record of what a delegate may sign, and its limits. |
| DID (decentralized identifier) | An identifier that resolves to a DID Document. Today it is the form of every verifiable identifier on the registry. |
| DID Document | The document a DID resolves to, with its keys, published credentials and service endpoints. |
| DIDComm | A protocol that uses DIDs to set up confidential, ongoing connections. Version 2 is the listed trusted channel protocol. |
| Digest | A fingerprint of a credential. |
| Distribution pool | The account that collects deposit-bound amounts, repayments, creation fees and network fees, and pays them out at each epoch boundary. |
| Ecosystem | A trust domain controlled by a corporation. It publishes credential schemas and a governance framework, and decides who issues and verifies. |
| Ecosystem DID | The current identifier of an ecosystem's verifiable service entry. It signs the schema credentials. |
| Ecosystem governance authority (EGA) | The body that governs an ecosystem: its controller corporation. |
| Ecosystem governance framework (EGF) | The rules that bind the corporations acting in an ecosystem. |
| Effective accreditation | An entry that has been validated and has started. |
| Epoch | A fixed period at whose end the trust unit value moves, the distribution pool is paid out and the network gas price is converted. |
| Essential credential schema (ECS) | One of the basic identity schemas: Service, Organization, Persona, User Agent, Badge. |
| Evaluated time | The time at which a trust resolution is run. |
| Exchange record | The record of a credential issuance or presentation. It is an event of the registry, not a stored entry. |
| Exclusion | A sanction apart from a slash. Everything the excluded party issued or validated stops being trusted. |
| Funding account | The account debited or credited for a corporation: its own, or its sponsor's. |
| Governance framework (GF) | The rules that bind a registry, an ecosystem or a corporation, anchored on the ledger as versions and documents. |
| Governance framework acceptance | The recorded act of accepting a version of a governance framework. It is required before acting under it. |
| Governance proposal | A proposal of the council, voted by its member corporations. |
| Grantor | A role given by an ecosystem to help operate it, for example to validate issuers or verifiers. |
| Holder | An entity that holds credentials and presents them. |
| Indexer | A service that follows a registry and serves its state, history and exchange records. |
| Issuer | An entity that issues credentials of a schema. |
| Issuer grantor | A role that validates and revokes the issuers of a schema. |
| Linked VP | A published presentation of a credential, listed in a DID Document. |
| Main fiat currency | The currency, fixed at the start of a network, in which the registry sets fiat values. |
| Native denom | The native token of a registry. |
| Network fee | The fee a transaction pays to run: its gas limit times the network gas price. |
| Network gas price | One price per unit of gas, set in fiat, the same for every validator in an epoch. |
| Network governance framework (NGF) | The governance framework of the registry itself. |
| Onboarding process | The process by which an applicant obtains or renews an accreditation. |
| Participant | Any entity recognized by one or several ecosystems. |
| Participation | A service taking part in a credential schema in one role. It outlives its accreditation entries, and ecosystem sanctions apply to it. |
| Presentable credential | A credential that its holder's own trust resolution accepts at the time of a request. |
| Proof of trust | The visual result of a trust resolution: the service, its owner and who vouched for the owner. |
| Recognized | For trust resolution, an accreditation that is within its effective window and not excluded. A slash debt does not remove it. |
| Resolver | A component that performs trust resolution. |
| Service controller | The corporation that owns a service and decides for it. |
| Slash | A penalty on a trust deposit, set by the network or an ecosystem, as a debt in fiat. |
| Sponsor, sponsorship | A corporation that pays fund movements, and optionally network fees, of another corporation. |
| Subject | The thing a credential makes claims about. |
| Transaction | An action that changes the ledger and pays fees. |
| Transition window | The time during which a former identifier is still accepted after a rotation or an ecosystem move. |
| Trust deposit | The trust unit balance of a corporation, its guarantee and the basis of its score. It can be slashed but never withdrawn. |
| Trust fee | A business fee one participant pays, distributed to others. |
| Trust resolution | The recursive check that decides whether a service is trusted. |
| Trust unit (TU) | A non-transferable accounting unit, minted when deposit-bound money is spent. Used only for trust scores. |
| Trust unit peg value | The value of one trust unit in fiat. It declines every epoch. |
| Trusted channel | A connection where each side has authenticated the other's identifier, with private, attributable messages. |
| Validator | Two meanings. In onboarding, the party that validates an applicant. In the network, a member of the validator set that produces blocks. |
| Verifiable identifier (VID) | An identifier bound to keys that another party can check and resolve. A DID is one. |
| Verifiable public registry (VPR) | The public ledger that stores ecosystems, schemas and accreditations, and charges and rewards participants. |
| Verifiable service (VS) | A service identified by a DID that conforms to the Verifiable Trust specification and has a resolvable proof of trust. |
| Verifiable service entry | The registration of an identifier on the registry, owned by one corporation. Other entries refer to it. |
| Verifiable trust credential (VTC) | A credential that follows the Verifiable Trust specification and links to a schema of an ecosystem. |
| Verifiable trust JSON Schema credential (VTJSC) | The credential an ecosystem signs to bind a JSON schema to its credential schema on the registry. |
| Verifiable user agent (VUA) | A user agent, such as a wallet, that enforces the trust rules when it accesses services. |
| Verifier | An entity that verifies credentials of a schema. |
| Verifier grantor | A role that validates and revokes the verifiers of a schema. |
| VS account | The account a service signs registry messages with, recorded on its service entry. |
| Whitelist | The list, kept by each wallet or service, of registries and of essential credential ecosystems it trusts. |

## From v4 names

| v4 name | v5 name |
| --- | --- |
| Participant (registry entry), Permission | Accreditation (entry) |
| Operator, operator authorization | Delegate, delegate authorization |
| VS operator, VS operator authorization | VS account, authorization terms on the verifiable service entry |
| DID field of a corporation or ecosystem | Verifiable service entry |
| Participant session | Recorded credential issuance or presentation |
| Trust deposit in VNA shares, with yield | Trust deposit in trust units, without withdrawal or yield |

For the full story, see [moving from v4](../build/from-v4/index.md).
