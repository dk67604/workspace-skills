# Workspace Skills

A shared collection of professional writing, Microsoft Office, engineering, and analytics skills across three profiles.

## Setup

1. Clone this repository or download it to your computer, then open a terminal in the repository root.
2. Install the [Codex CLI](https://developers.openai.com/codex/cli/) and sign in. Confirm the command is available with `codex --version`.
3. Run the command for your role below. The terminal session opens with a prompt that asks Codex to read the profile and its startup skills.

The profile instructions and skill files are included in this repository. The launcher reads them from your checkout, so no separate skill installation is required for these profile sessions.

| Profile | Command | Starting workflows |
| --- | --- | --- |
| Software engineer | `./scripts/start-profile software-engineer` | Git, debugging, tests, CI checks, engineering documents, and Google Docs or Slides |
| Chemistry PhD in electrochemistry | `./scripts/start-profile chemistry-professor` | Research explanations, literature reviews, electrochemical analysis, and thesis or publication figures and slides |
| Supply chain analysis and demand planning | `./scripts/start-profile supply-chain-analyst` | Inventory and supplier scorecards, SQL reconciliation, Power Query imports, forecast backtests, bias tracking, and planner overrides |

The previous `./scripts/start-profile demand-planner` command opens the combined profile.

The software engineer profile loads the upstream [Google Docs](skills/gws-docs/SKILL.md), [Google Slides](skills/gws-slides/SKILL.md), and [shared CLI guidance](skills/gws-shared/SKILL.md) at startup. The [Docs-writing helper](skills/gws-docs-write/SKILL.md) is available on demand. These skills were copied from the community-maintained [googleworkspace/cli](https://github.com/googleworkspace/cli) repository. Their [source revision and Apache 2.0 license](skills/gws-shared/UPSTREAM.md) are included.

To use these Google skills, install a compatible `gws` release and configure Google Cloud OAuth credentials using the [upstream setup instructions](https://github.com/googleworkspace/cli#authentication). Then sign in and check the available commands.

```sh
gws auth login
gws docs --help
gws slides --help
```

To open a role in Codex desktop, add `--app` before the role name. For example, run `./scripts/start-profile --app chemistry-professor`. In a new chat for the opened role folder, Codex uses that folder’s `AGENTS.md` to read the profile and its startup skills on the first request. To initialize an existing chat, use `--prompt` and paste its output.

The chemistry profile defaults to PhD-level electrochemistry in all writing and explanations. It loads [electrochemistry research](skills/electrochemistry-research/SKILL.md), source verification, and [instructional diagrams](skills/instructional-diagrams/SKILL.md) at startup. It adapts the level when a task specifies another audience. The command uses the existing `chemistry-professor` profile name.

Chemistry deliverables go to `~/Downloads/ws/` by default. Create that folder when needed and grant the active session permission to write there if its filesystem settings require it.

To verify setup, ask Codex “Which profile and startup skills did you load?” and compare its answer with the matching file in [`profiles/`](profiles/). The launcher supplies an instruction to read those files. Successful loading depends on the active session being able to access them.

After startup, try a request that names the audience, source material, and output. A supply chain analyst could ask, “Use the attached shipment report to build an Excel scorecard for our operations team. Calculate on-time delivery using the definition in the report and flag the three largest exceptions.”

If `--app` cannot open the desktop app, open this repository in Codex desktop, run `./scripts/start-profile --prompt chemistry-professor` with your chosen role, and paste the printed prompt into a new chat.

Every profile loads [D3 visualization](skills/d3-visualization/SKILL.md) at startup for interactive web charts and diagrams. These shared workflows are also available as relevant to the task.

| Skill | Use it for |
| --- | --- |
| [Research and evidence](skills/research-evidence/SKILL.md) | Literature reviews, technical comparisons, and verified citations |
| [Reproducible data analysis](skills/reproducible-data-analysis/SKILL.md) | Python or R analysis, notebooks, data validation, and static plots |
| [PDF documents](skills/pdf-documents/SKILL.md) | Reading articles, extracting tables, and producing reviewed PDF outputs |

The Google Workspace skills include upstream source and license information. The workspace-authored workflows link to the public skills and professional guidance used in their design. Analysis and PDF tasks use packages and tools available in the active environment. The relevant skill describes the checks to perform and the limitations to report.

## Edit and extend

- [`profiles/`](profiles/) holds role defaults and the lists of skills to load at startup or use on demand.
- [`skills/`](skills/) holds one editable `SKILL.md` per capability. Edit a shared skill once when guidance should apply across roles. Edit the role skill or profile when guidance should apply to one role.
- Skills use the tools available in the active Codex environment. Native Office editing needs an Office-capable tool. Live CI, SQL, ERP, and Power BI work needs access to the relevant system. File exports, query drafts, and local checks can support work when a connection is unavailable.

All profiles load the [professional writing skill](skills/professional-writing/SKILL.md). It applies guidance on leading with the main point, writing for the reader, and organizing information for scanning. [Microsoft Writing Style Guide](https://learn.microsoft.com/en-us/style-guide/top-10-tips-style-voice) · [Digital.gov Plain Language Guide](https://digital.gov/guides/plain-language/principles)
