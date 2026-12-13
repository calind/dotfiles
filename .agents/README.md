# Shared writing skills

On Linux and macOS, bootstrap installs the instructions, skills, licenses and
relative links from this repository. It needs no separate skill downloads.
Homebrew supplies vendir for maintainers. Bootstrap never runs vendir or
the skills' scripts.

Before installing, check for symlinked agent configuration directories.
Bootstrap stops if a shared parent is a link or a file. It backs up existing
managed skill directories under `~/.local/share/dotfiles/backup/` before
checkout. Keep unrelated skills in their own directories. Check for older
copies with the same skill name, including `iso24495` and `iso-24495`.

## Where agents find the files

Codex and GitHub Copilot CLI both discover skills in `~/.agents/skills/`.
Run `copilot skill list` to check the skills available to Copilot.

Edit [the shared instructions](AGENTS.md) to update the Codex global
instructions. By default, `~/.codex/AGENTS.md` links to this file.
If you set `CODEX_HOME`, check that directory for your active instructions.
A Codex `AGENTS.override.md` can replace the global instructions.

## Use the skills in Copilot cloud sessions

GitHub uses the root `.copilot/` directory to detect these dotfiles.
The personal instruction file links to `.agents/AGENTS.md`.
The entire `.copilot/skills` directory links to `.agents/skills`.
GitHub copies the repository into the cloud sandbox home without running
bootstrap.

On a local install, bootstrap backs up an existing `~/.copilot/skills/`
directory before placing the link. To make a backed-up personal skill
available again, move its directory to `~/.agents/skills/` under a unique name.

1. In your personal GitHub settings, open **Copilot > Cloud**.
2. Enable dotfiles and select `calind/dotfiles`. This selection also applies
   to Codespaces.
3. Start or resume a **Cloud** sandbox after the changes reach the dotfiles
   repository. GitHub Actions sessions do not use this personalization.
4. In the sandbox, verify that the instruction and directory links resolve
   and that the five `SKILL.md` files are readable through the directory link. Ask Copilot
   to apply `writing-policy` and `bcp14` to an example requirement. Check
   that Copilot loads both skills.

Verify the links before relying on them in cloud sessions. GitHub documents
the repository copy but does not specify how it handles symlinks.

[GitHub cloud-session setup](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/personalize-cloud-sessions)

## Choosing a writing style

The local [writing-policy](skills/writing-policy/SKILL.md) skill
selects a profile for each artifact or section.

| Profile | Skill | Example |
|---|---|---|
| Documentation | [ISO 24495](https://github.com/danyuchn/iso-24495-skill) | README structure |
| Communication | [plain-writing](https://github.com/docwriter-org/plain-writing-skill) | Commit body |
| Instructions | [ASD-STE100](https://github.com/danyuchn/asd-ste100-skill), strict | Deployment steps |
| Technical reference | ASD-STE100, STE-flavored | API field description |

The ISO 24495 import includes the shared principles and the English
techniques and examples. The upstream `SKILL.md` still refers to its Chinese
materials. The writing policy directs agents to use the shared principles
when those materials are absent.

The local [bcp14](skills/bcp14/SKILL.md) skill preserves the meaning
of requirements. **Required** loads it for every review or draft.
**Conditional** loads it for work on requirements. **Preserve only** keeps
existing obligations and loads the skill for explicit requirement work.
Loading the skill does not require adding keywords. A runbook can use
Documentation for context, Instructions for steps and BCP 14 for constraints.

Neovim reads `~/.agents/skills/plain-writing/SKILL.md` when it builds the
CopilotChat commit prompt. The model receives the skill text with the
staged diff. Guidance applies to the body. The capitalized imperative title
stays under 50 characters and text wraps at 72. If the skill is missing,
Neovim warns once and keeps the commit instructions.

## Maintaining the skills

Use a separate checkout. Vendir replaces the three upstream directories
listed in [vendir.yml](../vendir.yml). Local skills and instructions stay outside
those directories. Keep full fetch history so an older locked commit remains
available after a branch advances.

To reproduce the checked-in versions in a clean checkout, run:

```sh
vendir sync --locked
git status --short
```

Expect no changes. To refresh the pinned commits, run:

```sh
vendir sync
git diff -- vendir.lock.yml .agents/skills
git status --short
renovate-config-validator .github/renovate.json
```

Check that both plain-writing entries resolve to the same commit.
Review instructions, scripts, licenses, permissions, additions and removals
before committing the lock and skill files together. A skill can change
agent behavior or contain executable code. Do not run scripts as part of sync.

The Renovate configuration requests weekly lock maintenance on Mondays
before 06:00 in Europe/Bucharest. It limits updates to vendir and disables
automerge. The native manager needs a runner with vendir support. Renovate detects
the Git sources and refreshes the branch refs during lock maintenance.
Confirm that an update PR includes changed skill files as well as the lock
when upstream content changes. A local artifact test verified that the
native updater returns the skill files and lock together. Hosted scheduling
and PR creation for refreshes still need verification.

To add a skill, use its metadata name as the directory under `.agents/skills/`.
Add an independent vendir directory for an external skill. Keep its license
and dependencies. Update the routing table and bootstrap backup list.

## Checking discovery and routing

Run `copilot skill list` outside this repository and check for the five shared
skills. In a fresh Codex session, check that the global instructions resolve
through `~/.codex/AGENTS.md`. Ask Codex to list the shared skills and read a
reference. Check for missing names or duplicate copies.

Use the [routing matrix](skills/writing-policy/references/routing.md)
as expected results. Ask which skills apply to a README, an API contract,
and a commit body. Compare the answers with the table. Use the
[requirement examples](skills/bcp14/references/examples.md) to
check that rewriting preserves conditions, exceptions and obligation strength.
