# Installation

## Linux/macOS

```bash
curl -Lks https://raw.githubusercontent.com/calind/dotfiles/main/script/bootstrap | /bin/bash
```

## Personal Homebrew packages

The main `~/.Brewfile` installs packages shared by all setups. It also loads
`~/.Brewfile.local` when that file exists, allowing machine-specific packages.

To use the provided personal package list:

```bash
cp ~/.Brewfile.local.example ~/.Brewfile.local
brew bundle --global
```

Edit `~/.Brewfile.local` as needed. It is ignored by Git.

## Windows (PowerShell)

1. Clone the repository:
```powershell
git clone https://github.com/calind/dotfiles.git "$HOME\dotfiles"
```

2. Create a symbolic link to the PowerShell profile:
```powershell
New-Item -ItemType SymbolicLink -Path $PROFILE -Target "$HOME\dotfiles\Microsoft.PowerShell_profile.ps1" -Force
```

# Console font

[Source Code Pro, nerd-font](https://github.com/ryanoasis/nerd-fonts/releases)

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

Edit [the shared instructions](.agents/AGENTS.md) once. Each global
instruction file links to that file. Paths below are relative to your home.

| Agent | Instructions | Skill discovery |
|---|---|---|
| [Codex](https://developers.openai.com/codex/skills/) | `.codex/AGENTS.md` | `.agents/skills/` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `.claude/CLAUDE.md` | Individual links under `.claude/skills/` |
| [Pi](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/skills.md) | `.pi/agent/AGENTS.md` | `.agents/skills/` |
| [OpenCode](https://opencode.ai/docs/skills/) | `.config/opencode/AGENTS.md` | `.agents/skills/` and Claude compatibility |

These are default paths. Check custom profiles such as `CODEX_HOME`,
`CLAUDE_CONFIG_DIR`, `PI_CODING_AGENT_DIR` and `XDG_CONFIG_HOME`.
A Codex `AGENTS.override.md` can replace the global instructions.
OpenCode can see both the Claude links and their targets. If it reports
duplicates, check its Claude compatibility settings. Disabling Claude
compatibility also affects other Claude skills.

GitHub Copilot CLI also discovers the shared skills in `~/.agents/skills/`.
Run `copilot skill list` to check the installed names.

## Choosing a writing style

The local [writing-policy](.agents/skills/writing-policy/SKILL.md) skill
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

The local [bcp14](.agents/skills/bcp14/SKILL.md) skill preserves the meaning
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
listed in [vendir.yml](vendir.yml). Local skills and instructions stay outside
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
Allow only that path and its individual Claude link in `.gitignore`.
Add an independent vendir directory for an external skill. Keep its license
and dependencies. Update the routing table and bootstrap backup list.

## Checking discovery and routing

Run `ls -l ~/.claude/skills` and check each agent's instruction link.
Start a fresh session outside this repository. Ask the agent to list the
five skills, identify their paths, and read a linked reference.
Check for missing names, duplicates and unrelated skills that disappeared.

Use the [routing matrix](.agents/skills/writing-policy/references/routing.md)
as expected results. Ask which skills apply to a README, an API contract,
and a commit body. Compare the answers with the table. Use the
[requirement examples](.agents/skills/bcp14/references/examples.md) to
check that rewriting preserves conditions, exceptions and obligation strength.
