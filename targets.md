# Contribution targets

Last rebuilt: 2026-12-07

Scores are 1 to 5. For **Effort**, 5 means the quickest route to a first merged contribution.
All projects were checked on 2026-12-07. Activity was measured from git history on the default branch since 2026-11-07 (blobless clones). Merged PRs and issue state were read from public github.com pages. Contribution rules and AI policy were read in each repository's own files.

| # | Project | Skill | Responsiveness | Interview | Effort | Total | Change since 2026-10-15 |
|---|---|---|---|---|---|---|---|
| 1 | Inspect AI (UK AISI) | 5 | 4 | 5 | 3 | 17 | **New** |
| 2 | OpenEMR | 3 | 5 | 4 | 4 | 16 | Up (responsiveness) |
| 3 | Haystack | 5 | 5 | 4 | 2 | 16 | Up (responsiveness) |
| 4 | FastMCP | 5 | 5 | 4 | 2 | 16 | **New** |
| 5 | Arize Phoenix | 5 | 3 | 5 | 2 | 15 | Down (effort) |
| 6 | MCP C# SDK | 5 | 3 | 5 | 2 | 15 | Down |
| 7 | DeepEval | 5 | 3 | 5 | 2 | 15 | Up (no longer borderline) |
| 8 | Hermes Agent | 5 | 2 | 5 | 3 | 15 | Down (responsiveness) |
| 9 | LlamaIndex | 5 | 2 | 4 | 2 | 13 | Down; borderline |

Removed this rebuild: **MCP Python SDK** (see the excluded table).

---

## 1. Inspect AI
- **Link:** https://github.com/UKGovernmentBEIS/inspect_ai
- **What it does:** The UK AI Security Institute's Python framework for LLM and agent evaluations: tasks, solvers, scorers, sandboxes, a log viewer, and dataframe analysis of eval logs.
- **Why Arjun fits:** This is the core of his strongest area: automated evaluation harnesses, ground-truth sets and scoring. The code is Python. It is also widely used by evaluation teams, so it has high interview value.
- **Activity:**
  - Commits daily; the latest was on 2026-12-06.
  - Outside PRs are merged, for example #7008 (docs, 12-05), #6839 (12-01), #6588 (11-22) and #6389 (11-13).
  - There are 11 open `good first issue` issues, but 10 of them already have a PR or a claim. New ones are claimed within a day.
- **Contribution rules (CONTRIBUTING.md, AGENTS.md):**
  - Issue-first: a PR must reference an issue labelled `accepted` (`Fixes #N`), or it is closed automatically. A `good first issue` label implies `accepted`.
  - Trivial docs fixes (under `docs/` or README, under 25 lines) may go in directly.
  - Claim an issue by commenting. The claim lasts 7 days.
  - Use a Conventional Commits title. Don't edit CHANGELOG.
  - Fill in the PR template (Problem, Result, Compatibility, Validation, Agent review).
  - Run `uv sync --locked`, `make check` and `make test`. uv 0.13.4 or later is required.
- **AI policy:** "AI-assisted contributions are welcome on both paths — we use these tools ourselves." You must "understand, and be able to explain and defend, every line you submit".
  - Note the tooling you used in the PR description.
  - Run AI review passes in a fresh context and summarise them in the `### Agent review` section.
  - Any agent that comments must identify itself as a non-maintainer.

## 2. OpenEMR
- **Link:** https://github.com/openemr/openemr
- **What it does:** An open-source EHR and practice-management system with REST and FHIR APIs.
- **Why Arjun fits:** Healthcare domain, REST/FHIR integration and API testing. The catch is that the code is PHP.
- **Activity:**
  - Many merges on 12-06 and 12-07.
  - Outside merges include #15702 (FHIR PractitionerRole GET tests, 12-01), #15511 (docs, 11-25) and #15873 (12-06).
  - Good first issue #12343 tracks REST/FHIR API test coverage, one resource per PR. FHIR Location and FHIR Practitioner appear uncovered with no PR.
- **Contribution rules:**
  - Conventional Commit titles, for example `test(api): add FHIR Location GET coverage (#12343)`.
  - Claim the resource on #12343 first.
  - Tests use `ApiTestClient` with a real OAuth token.
  - A maintainer must approve CI runs for first-time contributors.
- **AI policy:** Welcomed. "If you used AI tooling (Claude, Copilot, ChatGPT, etc.) to create or modify code, indicate this with a commit trailer". Use `Assisted-By` or `Generated-By`.

## 3. Haystack
- **Link:** https://github.com/deepset-ai/haystack
- **What it does:** deepset's orchestration framework for production RAG and agent pipelines, including retrieval and LLM evaluators.
- **Why Arjun fits:** RAG pipelines and retrieval evaluation metrics.
- **Activity:**
  - 262 commits in 30 days.
  - About 30 or more community merges in the last 2 weeks, for example #14054, #13993 (LLMEvaluator) and #13904.
  - Issues are picked up within hours. Today there are **no free labelled issues**: `good first issue` is 0, and the single `type:documentation` issue is blocked.
- **Contribution rules:**
  - Conventional-commit title, plus the PR template.
  - A reno release note is required.
  - A CLA is required.
  - Avoid issues labelled "handled internally".
  - The new `.github/REJECTED_PULL_REQUESTS.md` requires a real-world report or maintainer confirmation. It rejects fixes found only by reading code or fuzzing, and behaviour changes without sign-off.
- **AI policy:** AI is allowed. "Review and understand all generated code". If the PR was fully AI-generated, add a short disclaimer.
- **Watch for:** new docs or example bugs, which get merged fast.

## 4. FastMCP
- **Link:** https://github.com/PrefectHQ/fastmcp
- **What it does:** The most widely used high-level Python framework for building MCP servers and clients.
- **Why Arjun fits:** MCP tool layers in Python, which is his day-to-day integration work.
- **Activity:**
  - 385 commits in 30 days.
  - Outside merges are frequent, for example #7048, #6836 and #6363, all on 12-04.
  - 5 open `documentation` issues, but their reporters have first claim.
- **Contribution rules:**
  - An external PR needs `Fixes #N` and you must be assigned (or the issue must be labelled `prs welcome`). Otherwise the PR is closed automatically.
  - The issue reporter has first claim on the fix.
  - Run `uv run prek run --all-files` and pytest.
- **AI policy:** "AI assistance is welcome under the same standards as other contributions. You remain responsible for understanding the change, verifying its behavior, and responding to review."
- **Best route in:** file a well-evidenced bug report yourself, which gives you first claim on the fix.

## 5. Arize Phoenix
- **Link:** https://github.com/Arize-ai/phoenix
- **What it does:** LLM tracing and evaluation: OpenInference traces, LLM-as-judge evaluators, datasets and experiments.
- **Why Arjun fits:** Evaluation harnesses, ground-truth datasets, and faithfulness and correctness scoring.
- **Activity:**
  - 273 commits in 30 days.
  - Outside merges, for example #17746, #18405, #18377/#18378 (12-03) and #18185.
  - 53 open `documentation` issues, including weekly docs-gap audits (#16988, #17092, #17326, #18040, #18371).
- **Contribution rules:**
  - "Not actively accepting feature contributions."
  - **"An open issue is not an invitation… wait for explicit confirmation from a maintainer."**
  - `make test-python` and `make format-python` must pass.
  - A CLA is required.
  - The PR template has an Agent/Steering/Verified block.
- **AI policy:** "You are welcome to use coding agents. You are responsible for what they produce." PRs that show no sign a person read and ran the diff are closed. The template asks for `**Agent:** <tool (model)>` and `**Verified:**`.
- **Why it moved down:**
  - Arjun's 10-16 comment asking to take #16988 item 3 got no reply. A maintainer then fixed most of item 3 in #17172 (10-22).
  - An outside docs PR for an audit (#18051) was closed as "largely zero-shotted via a coding agent".
  - Getting work accepted here needs a maintainer conversation first.

## 6. Model Context Protocol C# SDK
- **Link:** https://github.com/modelcontextprotocol/csharp-sdk
- **What it does:** The official .NET SDK for MCP clients and servers.
- **Why Arjun fits:** It combines .NET/C# with MCP, which matches both his developer background and his AI integration work.
- **Activity:**
  - 5 commits in 30 days. v2.4.1 was released 12-04.
  - Outside merges, for example #2034 (12-03), #1849, #1956 and #1933 (late October).
  - About 99 open PRs; many community PRs wait months.
  - 14 `help wanted` and 8 `documentation` issues. Every `help wanted` + `ready for work` issue already has a community PR.
- **Contribution rules:**
  - Open an issue first for anything not already covered.
  - PRs need tests and docs.
  - `dotnet build` treats warnings as errors. `dotnet test` needs Node 22.
- **AI policy:** The MCP org-wide AI_POLICY.md applies: "If you are using any kind of AI assistance… it must be disclosed in the pull request or issue, along with the extent". Trivial typo fixes are exempt.

## 7. DeepEval
- **Link:** https://github.com/confident-ai/deepeval
- **What it does:** A pytest-style LLM evaluation framework with RAG, agent and faithfulness metrics.
- **Why Arjun fits:** Agent and RAG evaluation, including his three-way scoring of citation presence, evidence support and correctness.
- **Activity:**
  - 419 commits in 30 days.
  - About 115 outside PRs merged in 30 days, in batches (65 on 12-04). That is up from about 51 in the prior 5 weeks, so it is no longer borderline.
  - There are 594 open PRs. New issues get duplicate PRs within hours.
  - 6 `help wanted` and 1 `documentation` issue, all old and large.
- **Contribution rules:**
  - The CONTRIBUTING.md is light: fork, branch, and optionally run `black`.
  - New metrics need `schema.py`, `template.py`, docs and tests.
- **AI policy:** None published.
- **Best route in:** file your own issue (for example a missing metric test) and submit the PR the same day.

## 8. Hermes Agent
- **Link:** https://github.com/NousResearch/hermes-agent
- **What it does:** Nous Research's open agent framework with skills, plugins, memory providers and a desktop app.
- **Why Arjun fits:** He is Hermes Agent certified, and the skills ecosystem matches his multi-agent workflow work.
- **Activity:**
  - Extremely high volume.
  - Outside **code** PRs are still mostly "salvaged": a maintainer re-lands them rather than merging them. Example: #163009 was re-landed as #164696 on 12-05.
  - Outside plugin-catalog PRs are merged directly (#164413, #164342, #164336 on 12-05).
  - 293 open `type/docs` issues. #154903 and #163545 have no PR.
  - There is no separate skills repo. Official skills live in `skills/` and `optional-skills/`.
- **Contribution rules:**
  - Search for duplicates first.
  - Conventional Commits.
  - `just test` and `just check` must pass (code-health ratchet).
  - The "Contributor Attribution Check" fails a PR unless your commit email is mapped under `contributors/emails/`.
  - Third-party integrations must ship as plugins.
- **AI policy:** No restriction. The repo ships an AGENTS.md for AI coding assistants.
- **Risk:** one reporter says PR creation was blocked for their account ("must be a collaborator"). Check that you can open a PR before investing time.

## 9. LlamaIndex
- **Link:** https://github.com/run-llama/llama_index
- **What it does:** A RAG and agent data framework, including evaluation modules.
- **Why Arjun fits:** Production RAG, retrieval scoping and the evaluation module.
- **Activity:**
  - 68 commits in 30 days, mostly from Renovate and one maintainer.
  - Few outside merges (#24599 on 12-01, #24463 on 11-25, #24138 on 11-11).
  - 17 `good first issue` issues, applied by a bot. Each relevant one already has a PR plus several people claiming it.
- **Contribution rules:**
  - Use uv. Run `make format` and `make lint`.
  - Unit tests are effectively required.
  - No new integration packages are accepted.
- **AI policy:** "We welcome AI-assisted contributions." Be transparent about where AI was used and how you verified it. Avoid complex or excessively large changes.
- **Borderline:** outsider responsiveness fell from 5 to 2. Drop it at the next rebuild unless this improves.

---

## Considered and excluded (2026-12-07)

| Project | Reason |
|---|---|
| modelcontextprotocol/python-sdk | **Removed this rebuild.** There have been no commits on main since 2026-11-05, so it fails the 30-day activity rule. Outside merges were already rare: a bot closes PRs automatically unless they are assigned or labelled `help wanted`. Re-check next rebuild. |
| modelcontextprotocol/typescript-sdk | No community-authored merges since late October. Every `help wanted` and `good first issue` issue has competing PRs or needs a decision. |
| modelcontextprotocol/servers, modelcontextprotocol/inspector | Both accept issues only, not pull requests. |
| github/spec-kit | Active and responsive, but there are still **zero** open issues labelled good first issue, help wanted or documentation. Every open bug already has a PR. The AI-disclosure rules are heavy but allowed: agent, model, mode and extent, `Assisted-by:` trailers, and a 3-open-PR cap. Watchlist. |
| medplum/medplum | Meets all criteria (TypeScript FHIR platform; AI is allowed), but every `open-to-community` good first issue already has a PR. Watchlist: re-check in 2–3 weeks. |
| neuml/txtai | Very responsive to outsiders, but its issues are not labelled. Near miss. |
| casact/chainladder-python | Its governance doc **restricts** AI-assisted work: "All external contributions and project interactions must be initiated by a human". Skipped under hard rule 7 (decided 2026-10-15). |
| explodinggradients/ragas | No commits since 2026-02-24 (checked 2026-10-15). |
| promptfoo, langfuse, comet-ml/opik, ragflow, pydantic-ai, mlflow | No open good first issue or help wanted issues. |
| chroma, qdrant-client, lm-evaluation-harness, microsoft/fhir-server | Their labelled issues are stale, from 2020 to 2024. |
| Firely .NET SDK, nazrulworld/fhir.resources | No labelled issues. |
| OpenProject | Ruby, and issues are tracked off GitHub. Its PR template asks you to rate AI involvement, which is not a ban. |
| makeplane/plane, TandoorRecipes, openIMIS, aviation tools (traffic, tangram, pyopensky, openap) | Excluded on 2026-10-15 and not re-checked. No new aviation or insurance repo met all criteria this time. |
