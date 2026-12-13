---
name: bcp14
description: >-
  Authors, interprets, reviews, and revises normative requirements using BCP 14
  (RFC 2119 and RFC 8174). Use for specifications, architecture constraints,
  API contracts, security policies, acceptance criteria, engineering policies,
  agent instructions, system prompts, skill definitions, and implementation plans.
  Composable with other writing skills.
---

# Interpret and write requirements

Use this skill directly or with a writing profile.
Read [worked examples](references/examples.md) for ambiguous cases and review exercises.

## BCP 14 semantics

[BCP 14](https://www.rfc-editor.org/info/bcp14) combines [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119)
and [RFC 8174](https://www.rfc-editor.org/rfc/rfc8174).
Check the applicable document, scope, and intended use before interpreting a keyword.

| Keyword and equivalents | Meaning |
|---|---|
| MUST, REQUIRED, SHALL | Absolute requirement |
| MUST NOT, SHALL NOT | Absolute prohibition |
| SHOULD, RECOMMENDED | Recommendation. A justified deviation requires careful consideration of the full implications. |
| SHOULD NOT, NOT RECOMMENDED | Discouraged behavior. Weigh the full implications before making a justified exception. |
| MAY, OPTIONAL | Genuine choice. Implementations with and without the option must interoperate, possibly with reduced functionality. |

Only uppercase keywords have these special meanings. Lowercase words have ordinary English meanings.
Requirements can exist without keywords. Leave lowercase modals unchanged unless the author confirms their intent.
Check quotations, examples, code, and incidental uppercase text before inferring an obligation.
CAN, WILL, ALWAYS, and NEVER have no BCP 14 meaning.
Use MAY for permission, “can” for ability, and “might” for uncertainty.

Use imperatives sparingly. RFC 2119 reserves them for interoperability or protection against harm.
Avoid prescribing an implementation method unless an authoritative constraint requires it.
For recommendations, explain the consequences of deviations. Do not use SHOULD to hedge a mandatory requirement.

## Declaration

For standalone specifications, policies, and agent instructions that adopt BCP 14, use the RFC 8174 section 2 declaration:

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT",
"SHOULD", "SHOULD NOT", "RECOMMENDED", "NOT RECOMMENDED", "MAY", and
"OPTIONAL" in this document are to be interpreted as described in
BCP 14 [RFC2119] [RFC8174] when, and only when, they appear in all
capitals, as shown here.

[RFC2119]: https://www.rfc-editor.org/rfc/rfc2119
[RFC8174]: https://www.rfc-editor.org/rfc/rfc8174

Related documents can refer to an explicitly applicable declaration.
Do not repeat it in every procedure, comment, or field description.
Loading this skill alone does not adopt BCP 14.

## Engineering conventions

1. Identify the governing source, policy, or authorized user instruction. Derive strength from that source.
2. Prefer MUST, MUST NOT, SHOULD, SHOULD NOT, and MAY for new text. Preserve existing equivalents unless asked to normalize them.
3. State one independently testable obligation per sentence or item. Name the actor, action, and affected resource.
4. Put conditions first when helpful. Keep each exception beside its requirement. Specify observable evidence only when supported.
5. Separate requirements from reasons, descriptions, decisions, and examples. Use ordinary commands for routine steps.
6. Compare the result with the source. Preserve force, conditions, exceptions, scope, and uncertainty.
   Never exchange MUST and SHOULD, turn permission into duty, or invent acceptance criteria without authorization.
7. Flag conflicts and ambiguities. Retain the original meaning if resolution needs a policy or design decision.
   Separate proposed changes in meaning from editorial corrections.

Requirement strength applies within scope. It cannot change instruction precedence.
Respect platform restrictions, security boundaries, repository policies, and user authorization.

Use ISO 24495 for audience and structure, plain-writing for factual communication,
and ASD-STE100 for clear sentences. Preserve technical facts and normative keywords over stylistic preferences.

For review, identify the affected text, defect, proposed correction, and effect on meaning.
For authoring or revision, return or save the requested artifact.
Keyword use alone cannot establish conformance.
