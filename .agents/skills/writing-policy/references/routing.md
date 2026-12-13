# Routing and acceptance matrix

Use these rows as expected results for creation, editing, and review.
A plus sign assigns strict Instructions to the indicated sections.

| Repository artifact | Primary profile | BCP 14 |
|---|---|---|
| README.md, ARCHITECTURE.md | Documentation | Conditional |
| SECURITY.md | Documentation + requirements | Required |
| AGENTS.md, CLAUDE.md, SKILL.md | Instructions | Required |
| CONTRIBUTING.md | Documentation + instructions | Required |
| GOVERNANCE.md | Documentation | Required |
| SUPPORT.md, MAINTAINERS.md, ROADMAP.md, CODE_OF_CONDUCT.md | Documentation | Conditional |
| Architecture decision records (ADRs) | Documentation | Required |
| RFCs, technical specifications | Documentation + instructions | Required |
| Design proposals, end-user and internal documentation, research reports | Documentation | Conditional |
| Issue and PR templates | Documentation | Conditional |
| CHANGELOG.md, release notes | Communication | Preserve only |

Recognize `docs/architecture/adr-*.md` and repository-specific ADR locations.
Separate architectural constraints from decisions, rationale, and history.
A recorded decision alone does not establish a new obligation.

| Engineering artifact | Primary profile | BCP 14 |
|---|---|---|
| Source comments (including Go), GoDoc, API reference and configuration comments | Technical reference | Conditional |
| OpenAPI, JSON Schema and Kubernetes CRD field descriptions | Technical reference | Conditional |
| Helm values, Terraform variable and output descriptions | Technical reference | Conditional |
| Test descriptions | Technical reference | Conditional |
| Functional and non-functional requirements, API contracts, protocol specifications | Instructions | Required |
| Acceptance criteria, evaluation criteria, test requirements | Instructions | Required |
| Human implementation plans | Documentation | Conditional |
| Agent implementation plans | Instructions | Required |
| Code review comments | Communication | Conditional |
| Bug reports, commit messages, PR descriptions | Communication | Preserve only |

Explain behavior, invariants, constraints, assumptions, and reasons for non-obvious choices.
Follow language conventions. Omit narration of obvious code.
For substantial PRs, cover purpose, changes, verification, risks, limitations, and remaining work.
Keep the repository template.

| Operations artifact | Primary profile | BCP 14 |
|---|---|---|
| Operational and deployment runbooks, installation and troubleshooting guides | Documentation + procedures | Conditional |
| Deployment and rollback procedures | Instructions | Conditional |
| Disaster recovery plans, incident response policies | Instructions | Required |
| Incident response procedures | Instructions | Conditional |
| Incident postmortems | Documentation | Preserve only |
| Threat models, infrastructure inventories | Documentation | Conditional |
| Security controls, compliance requirements, SLO definitions | Instructions | Required |
| Alert descriptions | Instructions | Conditional |

| Application text | Primary profile | BCP 14 |
|---|---|---|
| User-facing error messages, CLI help | Documentation | Conditional |
| Machine-consumed error descriptions | Instructions | Conditional |
| CLI and configuration validation errors, human-readable logs | Technical reference | Conditional |
| UI labels | Documentation | Preserve only |
| UI tooltips, notification emails, customer support responses | Documentation | Conditional |
| Status page updates | Communication | Preserve only |

For deterministic consumers, prefer structured data, schemas, and stable error codes.

| Agent artifact | Primary profile | BCP 14 |
|---|---|---|
| System and developer prompts, agent policies, delegation and handover instructions | Instructions | Required |
| Agent-to-agent communication | Instructions | Conditional |
| Agent implementation plans, MCP tool descriptions, function descriptions for agents | Instructions | Required |
| Agent evaluation criteria | Instructions | Required |
| Progress updates and completion reports | Communication | Preserve only |

## Check mixed and explicit requests

- A README with a deployment procedure uses Documentation for context and strict Instructions
  for the steps. Load BCP 14 for a clause that defines a requirement.
- A PR description that quotes a MUST preserves its force. If asked to evaluate the MUST, load BCP 14.
- An explicit request for plain-writing on a README selects that skill. Keep the conditional requirement review.
