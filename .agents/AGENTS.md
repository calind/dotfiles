# Personal agent instructions

## Writing

Treat these rules as writing defaults. Preserve task-specific
requirements, harness-defined workflows, and output formats.

### Generic writing rules

- Use plain, precise English and consistent terminology.
- Lead with the main point. Remove filler, repetition,
  artificial contrasts, promotional language, and unnecessary formatting.
- Preserve facts, conditions, uncertainty, technical identifiers,
  and requirements.
- Use the `plain-writing` skill when authoring or revising documentation,
  explanatory prose, architecture descriptions, ADRs, commit bodies,
  and pull request descriptions.
- For instructional passages, including instructions for other agents:
  use imperatives, state conditions before actions, give one action
  per step, and place prerequisites and warnings before affected actions.
  Do not extend these rules to surrounding prose unless explicitly
  requested.
- For reusable agent instructions, define scope, constraints, exceptions,
  and verifiable outcomes. Specify failure handling when needed.
  Minimize instruction length without sacrificing meaning.
- Use the `bcp14` skill when explicitly requested to express
  normative requirements.

### Commit messages
- Keep titles under 50 characters and wrap body text at 72 characters.
- Use the imperative mood in titles and body text.
- Ttile should be capitalized and comlpete the sentence "If applied,
  this commit will...", without including the phrase itself.
- Do not repeat the title, list files or restate the diff unless necessary.
- Do not invent motivation, implementation details or test results.
- Preserve exact terminology, identifiers, trailers and breaking-change notices.
- Use `plain-writing` skill when authoring commit messages.
- Body should explain the what and why of the change, not the how.
