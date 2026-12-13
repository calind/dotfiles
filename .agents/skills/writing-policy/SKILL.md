---
name: writing-policy
description: >-
  Selects and applies writing skills for documentation, technical communication,
  source comments, commit messages, pull requests, agent instructions,
  specifications, operational procedures, and normative requirements.
  Use when creating, revising, or reviewing prose.
---

# Select writing guidance

1. Identify the artifact, reader, purpose, and applicable conventions.
2. Follow explicit skill requests within their authorized scope. Otherwise use the most specific
   [routing rule](references/routing.md). For an unlisted artifact, use the closest purpose below.
3. Choose one primary profile for each artifact or logical section.
4. Load its skill with the native skill mechanism. If unavailable, read the installed
   `~/.agents/skills/<name>/SKILL.md` and required references.
5. Apply the independent BCP 14 rule below. If a skill is missing, use this policy
   and report the limitation when relevant.
6. For new content, draft from verified material before applying rewrite steps.
   Return the requested result. Do not announce the profile unless asked.

| Profile | Skill | Purpose |
|---|---|---|
| Documentation | iso-24495 | Help people find, understand, and use information. |
| Communication | plain-writing | Report facts directly and remove formulaic language. |
| Instructions | asd-ste100, strict | Give precise directions and state constraints. |
| Technical reference | asd-ste100, STE-flavored | Explain software behavior concisely. |

For a mixed document, use Documentation for the overall structure.
Use Instructions for procedures, security-sensitive directions, and normative clauses.
Apply each profile only where needed. Do not rewrite the whole document under each skill.

For ISO 24495, use the shared principles for all languages. This installation
includes the English techniques and examples. If the upstream instructions
refer to the omitted Chinese materials, use the shared principles for Chinese
text and the English techniques for any English sections.

## Independent requirement review

- Required. Load `bcp14` for authoring, editing, and review. Keywords and a declaration are not automatically necessary.
- Conditional. Load `bcp14` when defining, interpreting, reviewing, or changing requirements.
- Preserve only. Retain existing obligations. Introduce none. Load `bcp14` when the task explicitly concerns those requirements.

For unlisted artifacts, use Conditional. Preserve requirement strength in every profile.

## Common rules

These rules take priority over conflicting editorial preferences.

- Preserve facts, numbers, units, conditions, constraints, exceptions, scope, and uncertainty.
  Distinguish evidence from assumptions and proposals.
- Never invent requirements, measurements, benchmarks, guarantees, deadlines, implementation details, or verification results.
- Keep established terminology consistent. Preserve identifiers, commands, paths, API names,
  keys, error codes, quoted text, Markdown syntax, and code blocks exactly.
- Follow repository templates, commit formats, and language documentation conventions.
- Write factual descriptions. Remove marketing claims, unnecessary emphasis, invented jargon,
  slogans, rhetorical questions, artificial contrasts, and empty introductions.
- Prefer clarity to mechanical punctuation or length limits. Use lists, tables, or diagrams when helpful.
  Keep exhaustive requirements complete.
- Apply these rules only to prose. Leave code, configuration syntax, structured data,
  and machine identifiers intact.
- Respect higher-priority instructions, security boundaries, and task authorization.
  Loading guidance does not authorize running bundled scripts.
