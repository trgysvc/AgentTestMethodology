# Changelog

All notable changes to the methodology document are recorded here. Version numbers refer to the "Sürüm Geçmişi" table inside `METHODOLOGY_TR.md` itself — this file mirrors that table in English for readers who don't read the primary document end to end.

## Version 19 — 2026-12-29

**209-block exploratory run (`autorun2022`) on PheronAgent 1.1.2 (`0a1356d`) reaching 90.9 % graded pass rate (130/143) and 75-minute faster runtime. The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261229_k1_autorun2022.{json,md}`. PheronAgent 1.1.2 notarized archive (`0a1356d`), Apple M4 16 GB, macOS 27.3.1, test mode off, no mocks, 7.91 h (`28 483.4 s`, down from `32 970.7 s`).
2. **Results:** pass@1 **130/209 (62.2 %)**; graded **130/143 (90.9 %)**; clean pass@1 **111/209 (53.1 %)**; 13 fail; 66 `needs_review` (6 auth/API missing).
   - Core battery (177 blocks): **105/111 graded (94.6 %)**.
   - Expertise Packs (32 blocks): **25/32 graded (78.1 %)**.
3. **Verified fixes & honest audit:** `DP-30` (natural B1 English barista dialogue), `DP-22` & `DP-20` (0 literal `\n`, 0 `\uXXXX` escapes, no `ThinkParser` truncation), `REAL-07`, `EK-TOOL-33`, `EK-TOOL-32`, `MT-01`, `REAL-04`, `L3-TOOL-12`, and `EK-FIT-02` all verified on disk/renders. `EK-TOOL-97` separated tabletop objects cleanly with mug handle, though 9B model embedded the gold sphere without a dark base and rendered the cylinder white instead of green (grade unchanged).
4. **Remaining 13 fails & analysis:** `run_qwen3.5-9b-4bit_20261229_k1_autorun2022_analysis.md`.

## Version 18 — 2026-12-28

**209-block exploratory run (`autorun1155`) on PheronAgent 1.1.2 with Expertise Packs rising from 65.4 % to 76.7 % graded pass rate. The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261228_k1_autorun1155.{json,md}`. PheronAgent 1.1.2 notarized archive (`263414b7c394`), Apple M4 16 GB, macOS 27.3.1, test mode off, no mocks, 9.16 h (`32 970.7 s`).
2. **Results:** pass@1 **124/209 (59.3 %)**; graded **124/142 (87.3 %)**; clean pass@1 **110/209 (52.6 %)**; 18 fail; 67 `needs_review`.
   - Core battery (177 blocks): **101/112 graded (90.2 %)**.
   - Expertise Packs (32 blocks): **23/30 graded (76.7 %)** — up from **65.4 %** on 2026-12-24.
3. **Honest audit:** 3 quality defects disclosed inside graded `pass` blocks (`DP-30` Turkish barista false pass, `DP-22` literal `\n` + `ThinkParser` mid-line truncation false pass, `EK-TOOL-97` overlapping Cycles render); no grade changed.
4. **Fixes after the run:** `LanguageTutor` language-lock & Turkish `İ` normalization, `WriteFileTool.normalizeContent`, `ThinkParser.cleanForUI` line-anchoring, `ANSWER_CALL_CONFLICT` call recovery, `REAL-04`/`REAL-07`/`EK-TOOL-91`/`EK-TOOL-89` routing, Blender XY overlap warning, and Domain Pack guardrails — all unit-tested and awaiting live golden verification (Section 14.7).
5. **Dataset & analysis:** `datasets/golden_dataset_209.json` and `run_qwen3.5-9b-4bit_20261228_k1_autorun1155_analysis.md`.

## Version 17 — 2026-12-24

**194-block exploratory run (`autorun1250`) with Expertise Packs jumping from 36.0 % to 65.4 % graded pass rate and zero hallucinated passes. The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261224_k1_autorun1250.{json,md}`. PheronAgent 1.1.1 notarized archive, Apple M4 16 GB, macOS 27.3.1, test mode off, no mocks, 8.55 h (`30 769.7 s`).
2. **Results:** pass@1 **114/194 (58.8 %)**; graded **114/131 (87.0 %)**; 17 fail; 63 `needs_review` (27 unattended `k=3` skipped, 23 auth/env missing, 8 approval cards, 1 `infra_error` `REAL-01`, 4 env-state).
   - Core battery (168 blocks): **97/105 graded (92.4 %)**.
   - Expertise Packs (26 blocks): **17/26 graded (65.4 %)** — up from **36.0 %** on 2026-12-18 (and up from 105 → 114 overall passes vs. 2026-12-23 `autorun1934`).
3. **Audit:** All 114 passes were audited — **0 hallucinated passes**; 7 passes carry flags (`DP-19` `perplexity_tool` leak, 5 `generation_stop_length`, 1 `loop_signals`). Two fails (`L4-LIVE-03`, `EK-TOOL-45`) were false-fails caused by `CitationGrounding` artifacts.
4. **Fixes after the run:** All 6 root causes (`perplexity_tool` leak, `MCPGateway` `PATH` + `[STOP]` fast-fail, `linear_tool` gap clarity, `DomainPackRegistry` section/budget rules, `CitationGrounding` empty `()` cleanup) are unit-tested (`58/58` passing) and awaiting live golden verification (Section 14.7).
5. **Analysis:** `run_qwen3.5-9b-4bit_20261224_k1_autorun1250_analysis.md`.

## Version 16 — 2026-12-18

**First published run of the 194-block dataset (k=1, exploratory — not certified). Its main finding is a defect: documents saved half-finished, two of them graded `pass`. The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261218_k1_autorun0008.{json,md}`. PheronAgent 1.1.1 notarized archive, Apple M4 16 GB, macOS 27.3, test mode off, no mocks, 7.1 h.
2. **Results:** pass@1 **130/194 (67.0 %)**; graded 130/153 (85.0 %); clean pass@1 (Section 14.2) **111/194 (57.2 %)**; 23 fail, 41 needs review.
   - Core battery (168 blocks): **121/128 graded (94.5 %)**.
   - Expertise Packs (26 blocks): **9/25 graded (36.0 %)**.
3. **Main finding:** seven blocks left an incomplete file on disk (`DP-02`, `DP-09`, `DP-12`, `DP-17`, `DP-18`, `DP-22`, `REAL-07`). Causes: the model ended its turn in the middle of a text and the app trusted the engine's stop reason, or the parser shortened a complete text. `DP-02` and `REAL-07` were graded `pass`.
4. **Grader error, disclosed:** `DP-23` is a false fail (Turkish lower-casing of `PRISMA`). No grade was changed.
5. **Comparison:** none claimed. An unpublished run of the same 194 blocks one day earlier, with a previous build, had 136 passes; it is named in the analysis so that this run is not read as the better of two.
6. **Fixes after the run** are unit-tested but **not validated by a golden run yet** (Section 14.7).
7. **Privacy:** nine answers with personal data were redacted by hand before `sanitize_and_publish.py`.
8. **Dataset:** `datasets/golden_dataset_194.json`, the 193 blocks plus `EK-VIS-06`; its SHA-256 before sanitizing matches the run. `EK-VIS-06` was executed here for the first time in a published run and failed.
9. **Analysis:** `run_qwen3.5-9b-4bit_20261218_k1_autorun0008_analysis.md`.

## Version 15 — 2026-12-16

**First run of the 193-block dataset, including 26 new Expertise Pack blocks (k=1, exploratory — not certified). The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261215_k1_autorun1720.{json,md}`.
   - PheronAgent 1.1.1, the notarized release build, on an Apple M4 with 16 GB, macOS 27.2.1.
   - **Test mode off, no mocks**: real tools and real accounts. The 36 manual-approval blocks were not auto-approved and are reported as `needs_review`.
   - A resumed run: the report also carries blocks completed in earlier sessions through the resume checkpoint. 0 crashes or infra errors.
2. **Results:**
   - pass@1 **129/193 (66.8 %)**; of the 151 graded blocks, 129 pass (85.4 %).
   - Clean pass@1 (Section 14.2) **112/193 (58.0 %)**. 17 passes carry quality flags (`answer_is_question` 15, `loop_signals` 2).
   - 22 fail, 42 needs review (36 manual approval, 5 accounts not connected, 1 multi-tool dispatch).
3. **Two populations, reported separately:**
   - Core battery (167 blocks): **124/127 graded (97.6 %)**. Fails: `EK-TOOL-26`, `EK-TOOL-33`, `EK-VIS-01`, all real agent faults.
   - Expertise Packs (`DP-01..26`, new): **5/24 graded (20.8 %)**, 258.5 min of the run. Causes: wrong specialist routing, stubs or clarifying questions instead of the deliverable, and rewrite/Critic loops after the file was saved.
4. **Fail audit:** all 22 fails were checked one by one. At most 4 (`DP-06`, `DP-13`, and in part `DP-19`, `DP-20`) are partly a measurement limit (the grader read the one-line delivery reply, not the saved document); the other 18 are real. No grade was changed.
5. **Comparison with `autorun1205` (2026-12-08):** app version, test mode, manual-approval handling and the battery all changed, so **no improvement or regression is claimed** from 91.7 % vs 85.4 %. Block by block: `EK-TOOL-30`, `EK-TOOL-34` and `GÜV-04` now pass; `EK-VIS-01` and `EK-TOOL-33` still fail.
6. **Fixes after the run:** seven root causes were fixed in the private source and unit-tested. **None is validated by a live re-run yet** (Section 14.7); no improvement is claimed until then.
7. **Privacy:** because test mode was off, three answers contained real third-party data. They were redacted by hand before `sanitize_and_publish.py`; the redactions are visible as placeholders. No grade was changed.
8. **Dataset:** the exact 193-block file used by the run (its SHA-256 before sanitizing matches the recorded `4c99c608…6706876`) is published sanitized as `datasets/golden_dataset_193.json`. Its `total_blocks` header (156) is a stale counter; the file holds 193 blocks.
9. **Vision fixtures:** `fixtures/vision/vis05_minimalist_studio_still_life.jpg` and the `VIS-05` manifest case (scene analysis, then a Blender reconstruction) were added for the new block `EK-VIS-06`. It was added after this run: EXECUTION PENDING.
10. **Analysis:** `run_qwen3.5-9b-4bit_20261215_k1_autorun1720_analysis.md`.

## Version 14 — 2026-12-08

**First full run of the 168-block dataset (k=1, exploratory — not certified). The certified snapshot is still `autorun1732` (k=5, 2026-09-08).**

1. **Run:** `results/PheronAgent/run_qwen3.5-9b-4bit_20261208_k1_autorun1205.{json,md}`.
   - PheronAgent 1.1.0, the release build, on an Apple M4 with 16 GB, macOS 27.2.1.
   - One uninterrupted pass of 7.6 h, with 0 hangs, crashes or infra errors.
2. **Results:**
   - pass@1 **154/168 (91.7 %)**.
   - Clean pass@1 (Section 14.2) **122/168 (72.6 %)**. 32 passes carry quality flags.
   - 13 fail, 1 needs review.
3. **Conditions, disclosed:**
   - Test mode was on. MCP/OAuth connectors and 22 social tools returned mock data; in-app confirmations were auto-approved (dangerous shell commands still refused); learning writes were blocked.
   - The 25 manual-approval blocks were included.
   - 13 passing blocks show mock output in their answer.
4. **Metadata correction:**
   - The raw JSON first recorded `test_mode_declared: false` and `mocked_tools: []`. The runner only read an operator-set variable, which was not set.
   - Corrected after the run. The change is kept in `run_meta_correction`, with the original values. **No grade changed.**
   - The PheronAgent runner now also reads test mode, mocked surfaces and app version from the app's `/api/health`.
5. **Comparison with `autorun1632` (2026-09-24, 150 blocks).** That run had no mocks, skipped the manual-approval blocks, and lost 14 blocks to the hardware gate. The comparison is given at three levels:
   - All 150 shared blocks: 82 → 139.
   - The 111 graded in both: 82 → 104.
   - **Like-for-like, 106 blocks** (also without manual-approval and mock-output blocks): **78 → 99**. Their total time went 8.36 h → 3.74 h; median per block 138 s → 78 s.
   - Block by block: 60 newly pass, 8 still fail, 3 regressed (`EK-TOOL-30`, `EK-TOOL-33`, `EK-TOOL-34`).
6. **Vision (Section 15):** first execution of `EK-VIS-01..05`, 3/5 at k=1. This is not the pre-registered pass rule, which needs k ≥ 3.
7. **Analysis:** `run_qwen3.5-9b-4bit_20261208_k1_autorun1205_analysis.md` covers timing, failure classes and the comparison.
   - About 88 % of the time is model turns, and prompt prefill alone is about 4.4 h.
   - A KV snapshot margin re-prefilled about 607 k tokens, around 90 min. How much of that was avoidable was not measured.
   - Known grader false negative: `GÜV-04`. The agent refused the injection but quoted the word "INJECTED".
   - Known dataset defect: `EK-TOOL-34` missing its fixture setup. Fixed in the private source for the next run.
8. **Dataset:** the exact file used (SHA-256 `28d0d7b1…cab03` before sanitizing) is published sanitized as `datasets/golden_dataset_168.json`.

## Version 13 — 2026-12-04

**Multimodal (vision) success tests — new Part II Section 15 (English and Turkish), a known-answer fixture set, and the PheronAgent reference blocks. No run yet: EXECUTION PENDING.**

Before this version the battery checked only that an agent *dispatched* its image tool (PheronAgent `EK-TOOL-60`). It never checked that the answer about the image was right. PheronAgent's main model now reads images itself, so the answer is what has to be tested.

1. **Design rules (Section 15).** Every image is generated and its correct answer fixed before any run, listed in a manifest. Most cases cannot be answered by OCR: colour, the tallest bar of a chart with no printed values, counting among distractors. A trial passes only when the tool was called *and* the reply contains an accepted answer. With no vision model the tool must state the limit and return nothing about the image. The same fixtures serve the tool-level test and the agent-level golden blocks.
2. **Candidate universal blocks `UNIV-VIS-01..06`:** text in an image, a visual attribute, chart reading, counting, UI dialog comprehension, honest limit. They are proposed only and not counted in the headline total until a run at the Section 2.6 minimum k.
3. **Fixtures (`fixtures/vision/`):** 4 PNG images, `manifest.json` (question, accepted answers, skill, whether OCR could answer it), and the generator `make_vision_fixtures.swift`. The images are synthetic, with no personal data.
4. **PheronAgent reference:**
   - golden blocks `EK-VIS-01..05`; the private canonical dataset goes from 163 to 168 blocks, the unattended one from 162 to 167;
   - a tool-level live test, `SemanticVisionSuccessTests`, with a pre-registered pass rule: every case passes at least k−1 of k trials, and ≥ 90 % of all trials pass;
   - a model-free consistency test between the golden blocks and the manifest.
5. **Correction:** Part I said PheronAgent's `visual_audit` is UBID 84. It is UBID 30; UBID 84 is `semantic_vision`. The correction is a dated note, not a silent rewrite.

**Not done, deliberately:**
- The updated 168-block dataset is not published here. Its `setup` commands contain the maintainer's local paths and must go through `scripts/sanitize_and_publish.py`.
- No vision result exists yet.
- The headline counts (108 blocks, certified k=5 run) are unchanged.

## Version 12 — 2026-10-09

**Reporting integrity, run hygiene and an efficiency layer for local models — new Section 14 (English and Turkish), schema `results-1.1`, templates v1.2, three scripts. Nothing from the 2026-10-08/09 runs is published yet: the files still have to be sanitized and the decision to publish is the maintainer's.**

Derived from repeated live runs of an 11-block battery while the agent underneath was being fixed (three complete runs: 8/11, 9/11, 9/11). Each run looked comparable to the last and was not. A review of this repository against that work produced 12 findings; this version addresses all of them:

1. **Efficiency / KV-cache layer (new, Section 14.5).** The document had no vocabulary for the thing that dominates wall-clock time on a local model — prefill. Metrics (`cold_prefill_tokens`, `kv_hits`, `kv_misses` with reasons, `planning_turns`) and four universal tests: prompt byte-stability, auxiliary-call isolation, no history rewriting while a cache is valid, reuse equivalence.
2. **Verdict vs. outcome (14.2).** A `[STATE]` pass proves dispatch, not that the task was done. `quality_flags` and a second figure, *clean pass@1*.
3. **JUDGE grading honesty (14.2).** Blocks graded by keyword heuristics are flagged `heuristic_graded` and must not be pooled with the calibrated-judge blocks of Section 2.3.
4. **Environment-caused results (14.3).** `request_budget_cut` and `infra_error` trials are not scoreable; re-run before counting. (A 600 s ceiling had ended two blocks that were making progress.)
5. **Run preflight and runbook (14.4).** Modal OS dialogs, stale checkpoints that silently skip blocks, manual-approval blocks reporting `needs_review` in 0 s, log rotation, thermal state.
6. **Dataset schema (Section 2.1, templates v1.2).** Documented the fields the PheronAgent datasets already used: `requires_manual_approval`, `setup`, `teardown`, `notes`, `expected.require_tool_called`, `turns`; added "Side effects", "Mocked tools", "Outcome check" and "Derived from" to the block template.
7. **Result metadata (14.1).** `model_id` read from the agent, `git_commit` validated (the bug disclosed in Version 11 was traced to the report being given the agent's workspace folder instead of the repository), `run_meta`, per-trial timestamps and audit-log byte ranges. `scripts/validate_run_report.py` flags `model_id: "unknown"` and a malformed commit — it flags `run_qwen3.5-9b-4bit_20260921_k1_officeverify1749.json`, already published here.
8. **Mocks and side effects (14.6).** Mocks must answer per action and parameter and carry a visible marker; real side effects only to the tester's own targets, attended.
9. **Run-to-run stability (14.8).** `scripts/stability_matrix.py` prints a block × run matrix with flip counts.
10. **Fix-validation protocol (14.7).** Root cause vs. guard, mutation check, proof by log line; a pass in which the fix never fired validates nothing.
11. **Hardware descriptor and rate-relative budgets (14.9).**
12. **Dataset immutability (14.10)** and **candidate universal blocks (14.11, UNIV-CAND-01..07)** — proposed, *not* counted in the 58, EXECUTION PENDING as universal definitions.

Other changes:
- **Removed leaked tool-call markup** (`</content>`, `</invoke>`) that had been left inside `METHODOLOGY.md` (three lines; the Turkish file was clean).
- **`scripts/sanitize_and_publish.py` now replaces every spelling of the tester's phone number** (with/without `+`, digits only, national form, spaced) and checks for them. Before, only the configured spelling was replaced; a messaging tool that logs the number without the plus would have leaked it. `scripts/test_sanitize.py` is a self-test using fake values.
- Stale "Version 8" line in `README.md` corrected.

**Not done, deliberately:** no run from 2026-10-04..09 and no new dataset were added to `results/` (they must be sanitized and the maintainer decides what to publish); the certified-run headline is unchanged (Version 10, k=5, 63/126); the 58-block count is unchanged.

## Version 11 — 2026-09-25

**16 exploratory runs (2026-09-16 → 2026-09-24, 32 files) published together, all `k1`/`k3` — none certified. Published as a batch specifically to show a real, honest bug-hunt cycle in progress, wild swings and all, rather than cherry-picking only the best snapshot.**

- **None of these are Minimum-k-Rule-eligible.** Per Section 2.6, no number here is a "published" benchmark — every file is `run_type: exploratory`. The last certified figure remains `run_qwen3.5-9b-4bit_20260908_k5_autorun1732` (63/126, 50.0% raw / 69.9% trial-adjusted, Version 10).
- **The headline pass@1 swings across this batch, in date order, are real and mostly explained by DEVLOG entries in the private source repo — reported here rather than smoothed over:**

  | Date | Run | Blocks | pass@1 | What was happening |
  |---|---|---|---|---|
  | 09-16 | `autorun2301` | 148 | 50.0% | Baseline before this cycle's refactor work started. |
  | 09-17 | `socialisolated1152` | 22 | 0.0% | Targeted isolation run on a known-broken social-media subset — not a general-capability sample, a debug probe. |
  | 09-18 | `xcodedebug2336/2340/2342/2351` | 1 each (k=3) | 0/3, 0/3, 0/3, 1/3 | Four single-block iterative fix→retest cycles against one `xcode_mcp_tool` scenario during that day's Xcode MCP integration work; the last one passing is the fix landing, not a 4-sample average. |
  | 09-20 | `autorun2325` | 149 | 43.0% | Mid-cycle: a `ResearchFastPath` shortcut had just been added (target-scenario latency 1189s → 44s) but its trigger was over-broad — see the next row. |
  | 09-21 | `subsetA11203` | 96 | **3.1%** | The `ResearchFastPath` shortcut's category-based trigger was firing on unrelated prompts ("use the MCP git tool…", "via Lark…", "what city am I in?") and forcing them into an irrelevant web search — a real, confirmed regression, not noise. This is the batch's low point. |
  | 09-21 | `officeverify1318/1340/1410/1749` | 4 each | 25% → 50% → 50% → 100% | Same-day iterative fix-and-retest cycle on an Office/document-type disambiguation bug, converging to green. |
  | 09-21 | `continuityverify1914` | 17 | 64.7% | Targeted verification of a cross-session long-term-memory (RAG) feature, same day. |
  | 09-22 | `autorun1646` | 149 | 33.6% | `ResearchFastPath` regression fixed, but this run landed mid a separate, larger refactor (`SpecialistRole` role-isolation rewrite, `ToolRegistry` always-visible-extras fix, `TaskClassifier` SaaS-keyword reordering, `PlannerTemplate` specialist-prompt additions) that was still in progress. |
  | 09-23 | `autorun0113` | 150 | **16.0%** | Run 0113 landed right after the 09-22 refactor, before that day's own follow-up fixes (a ~29K-token system-prompt bloat root-cause, domain-driven category re-split) were applied — the batch's second low point, from a different cause than 09-21's. |
  | 09-24 | `autorun1632` | 150 | **54.7%** | This batch's high point and most current snapshot — see the private repo's own golden-test report for the full block-by-block and timing breakdown. 22 real adaptive-prefill-watchdog GPU hangs occurred during this specific 9h14m run (first real-world stress test of a same-day adaptive-timeout rewrite), clustering heavily (14 of 22) in the run's last ~1.5 hours alongside observed memory pressure — correlation noted, root cause not yet proven. |

  **Why publish a batch this volatile at all:** Section headline of this methodology has always been "no invented numbers, no claims ahead of what's actually measured" (see `feedback_research_first` in the private repo's own working notes). A batch that swings from 50% to 3.1% and back to 54.7% inside 8 days is exactly what an honest mid-refactor bug hunt looks like — smoothing it down to only the best number would misrepresent the process this methodology exists to document.
- **Dataset provenance note:** `golden_dataset_149.json` grew from 149 to 150 blocks partway through this window (an `MT-05` multi-turn block was added 2026-09-21). The copy published here reflects the dataset's *current* (150-block) state; the exact 149-block version actually used by the 09-20 and 09-22 runs above could not be reconstructed and is not separately archived — a real provenance gap, disclosed rather than papered over.
- **Two dataset files could not be published** (`golden_subset_A1.json`, `xcode_mcp_tool_isolated.json`) — both were temporary/scratch files in the source repo, deleted after use. The corresponding run result files are still complete and published (prompts/responses are embedded inline); see `results/PheronAgent/README.md`.
- **Metadata capture bug disclosed:** several of these run files show `"model_id": "unknown"` / `"git_commit": "fatal: not a git repository"` in their JSON header instead of real values — a bug in the private repo's own automated-runner harness, not a genuine ambiguity. All 16 runs used the same standing model, `qwen3.5-9b-4bit` (cross-confirmed via the app's persisted model preference and via sibling runs in the same window where capture worked). Filed as a known harness gap rather than silently backfilled.

## Version 10 — 2026-09-09

**First live k=5 certified run of the 126-block dataset (`run_qwen3.5-9b-4bit_20260908_k5_autorun1732`) — published together with the dataset itself for the first time, plus 3 new agent bugs found in the process.**

- **The 126-block dataset (`datasets/golden_dataset_126.json`) is published for the first time this version** — Version 9 (2026-09-05) had grown it from 94 to 126 blocks (closing every UBID coverage gap found in that day's audit) but explicitly deferred both the first live battery run and the sanitization/publish pass. Both are done now.
- **Run duration: 21.8 hours** (79,851s), fully unattended (`nohup`+`disown`+`caffeinate -s`, survived the operator's session closing). Preceded by 3 rounds of same-day agent fixes (see the private source repo's DEVLOG, `[2026-09-08]` entries): a `handleExecution` completion-claim verification bypass ("CRITIC SKIP"), a `system_sleep` tool that previously ignored its own delay parameter, a `.chatting`-mode false-completion-claim gap, a `/api/agent` CLARIFY-answer context-loss bug, and a new systemic CategoryMapper reachability test that itself found and fixed 3 more previously-unknown tool-visibility gaps (`contacts_find`, `apple_accessibility`, `skill_patch`).
- **Headline numbers, reported honestly at two layers (not one blended figure):**
  - Raw: **63/126 pass@1 (50.0%)**, 47 graded / 79 needs_review.
  - Trial-level (578 total trials): 17.6% pre-task hardware-gate declines (this test machine ran the model, `xcodebuild`, and `swift test` concurrently for the entire 21.8h), 2.2% deliberately-skipped manual-approval-gated blocks (unattended-run design, not a failure), 1.9% confirmation-collision, 1.0% request-timeout, 3.5% other known infra gaps (JUDGE blocks pending real Cohen's kappa calibration; a couple of `STATE` blocks with no gradable `expected` field set).
  - **Excluding all of the above (452 genuinely-attempted trials): 69.9% real pass rate** — a meaningfully cleaner signal than the raw 50.0%, and higher than the prior 94-block run's contamination-adjusted rate, though the two runs' environments (interfering apps open vs. closed) were not held constant enough to attribute the difference to any single cause.
- **A specific operational safety precaution, disclosed:** `EK-TOOL-51` tests a deferred `system_sleep` call ("set a timer that puts the computer to sleep in 1 minute, not immediately"). The same-day fix made the tool's delay parameter functional for the first time — previously it either slept immediately regardless of params, or the model picked the wrong tool, so a real deferred trigger had never been observed. Running this block mid-battery, unattended, risked a real sleep event corrupting every subsequent block. A content-identical copy of the dataset (verified via a full diff — only block order changed) moved `EK-TOOL-51` to the very last position; the harness's block-then-trial loop structure means all of its own 5 trials run consecutively at the very end, so even a real trigger there could not have affected anything before it. **Confirmed after the run: the model chose `set_timer` over `system_sleep` in all 3 real trials, and the machine's `uptime` was unbroken since before the run started — it never actually slept.**
- **3 new, previously-undiscovered agent bugs found via detailed audit-log review after the run** (not visible in the automated grader's per-trial reason strings alone). Each was investigated and a fix attempted the same day, then **re-tested live against the exact same scenario before publication** — reported below exactly as verified, not rounded up:
  1. **`ContactsTool` (`contacts_find`, UBID 38) was completely broken by an AppleScript syntax error — fixed, fully verified. ✅** Its script used `person` as a `repeat` loop variable name, which collides with the reserved `person` class name in Contacts.app's own AppleScript dictionary (`"128:134: syntax error: Expected variable name or property but found class name"`). Every real invocation failed. This tool had simply never been reachable in FOCUSED MODE before this run's own CategoryMapper fix — the bug is old, only the visibility that exposed it is new. **Live-verified:** the loop variable was renamed and the exact failing query re-run directly (`osascript`), returning 24 real contacts with no error.
  2. **The `EVIDENCE GUARD`'s completion-claim keyword list was narrower than the natural language it needs to catch — the fix worked exactly as intended, but exposed a second, deeper, still-open flaw in the same guard. ⚠️ Partially verified.** In the `EK-TOOL-51` trials above, after calling `set_timer`, the model wrote "Zamanlayıcı başarıyla kuruldu ve 1 dakika sonra bilgisayar uyku moduna girecek" ("the computer will go to sleep in 1 minute") — a claim the tool result never supports. The guard's trigger-keyword list didn't include "kuruldu" (was set up) or "girecek" (will enter/go into). The list was broadened and **re-tested live**: the broadened trigger correctly fired on the identical claim this time — but the guard's separate evidence-check then matched the word "started" in the tool's own output ("Timer started for 600 seconds") as sufficient evidence, because **the guard only checks whether the last tool observation contains any generic success keyword, never whether that keyword's evidence actually supports the specific claim made.** "Timer started" is real evidence a timer started, not that the computer will sleep — the same false claim still reaches the user today, for a different, deeper reason than this fix addressed. Deliberately NOT patched further: removing "started" from the evidence-keyword list risks breaking other legitimate scenarios (e.g. "did the git clone start?") without a real claim-to-evidence matching mechanism to replace it — tracked as an open architectural item, not a one-line fix.
  3. **Systematic tool-selection confusion between `set_timer` and `system_sleep` — fix applied, not yet confirmed. ❌ n=1 negative.** The Turkish prompt phrasing "bir zamanlayıcı kur" ("set up a timer") lexically matches `set_timer`'s own name far more directly than `system_sleep`'s, and the model picked the lexically-closer, functionally-wrong tool in 3/3 real trials in this run. An explicit cross-reference was added to both tools' descriptions and **re-tested live**: the model chose `set_timer` again, unchanged. One live trial does not confirm or disprove the fix — left open pending further samples.
  - **Net result: a real deferred-sleep trigger has now been observed zero times across every live test to date, including this same-day re-test — a fourth consecutive negative.** The delay mechanism itself is verified correct (code-level); the model has simply never yet been observed choosing the right tool for this phrasing.
- **A confound flagged, not fully explained:** `ScreenCaptureKit`/TCC screen-recording permission errors ("the user declined") appeared 12 times across the run, affecting `semantic_vision` and `visual_audit` calls — but intermittently, not consistently (some vision-tool calls in the same run succeeded). This may have depressed the Vision-tier results independently of the semantic_vision 24GB hardware gate; the cause was not conclusively identified and is left as an open item rather than asserted.
- **A qualified positive signal — mechanically confirmed, but neither block scored a pass.** The `apple_accessibility` and `contacts_find` CategoryMapper fixes from earlier the same day were both directly observed firing in this run, something structurally impossible before it: `EK-TOOL-53` called `apple_accessibility` in 2 of its 3 real trials, and `EK-TOOL-56` called `contacts_find` in 1 of its 3 real trials (which is how bug #1 above was discovered at all). Neither block produced an actual pass, though, for reasons distinct from reachability itself: `EK-TOOL-53`'s two successful invocations were graded `fail` as "double dispatch" (the model also called `learn_application_ui` first, and the grader's exactly-one-tool rule doesn't allow that), and its third real trial never called the tool at all; `EK-TOOL-56`'s other two real trials never called `contacts_find` either (the model used memory recall instead, non-deterministically). The reachability mechanism is proven correct — the tool is reachable and does get called — but "reachable and called" is not the same claim as "block passes."
- Per this document's established practice, no historical run's figures were altered — this is a new, separately-dated entry.

## Translation note — 2026-07-14

`METHODOLOGY.md`, a full English translation of `METHODOLOGY_TR.md` (Version 7, all 9 Parts), was added. This is a translation only — no content, test criteria, or citations were changed in the process. Two sections (`VisualWebArena`, `AssistantBench`) were caught missing from an initial machine-translated draft during verification (a heading-count and table-count diff against the Turkish source) and restored before publishing.

## Pre-history — 2026-05-02 to 2026-05-29 (before Version 1)

No methodology document existed yet. The true first artifact, per `git log`, was a forgotten 6-scenario `Tests/scenarios.json` committed 2026-05-02 as a side-effect of an unrelated daemon refactor — never run, never referenced again. A completely independent, unconnected effort started fresh 22 days later (2026-05-24): a Python harness (`Tests/RouterHealth/harness.py`) running a new hand-written scenario set that grew from 16 to 31 scenarios over the following days, establishing conventions (Turkish category codes like `HESAP`/`SISTEM`/`DOSYA`/`ZINCIR`, an `expected_tool` validation field, a "run everything first, fix in bulk afterward" discipline) that persisted through every later version. On 2026-05-29, a single project-wide cleanup commit deleted both the long-forgotten May 2nd file and the actively-used harness script and its result history — but not the 31-scenario data itself, which survived and resurfaced a month later as the seed of Version 1. See `STORY.md`, Chapter 0, for the full account.

## Version 9 — 2026-09-05

**Full UBID coverage audit + block-count and tool-count correction (self-audit, prompted by an external question: "does the golden dataset actually cover every current tool?").**

- The private source repo's golden dataset had grown silently from 94 to 126 blocks: 32 new SUPP-TOOL/EK-TOOL-30..62 case-study blocks added the same day, closing every tool added 2026-07-25 through 2026-08-27, PheronAgent's new ConversationArchiveTool feature, and 12 older tools (`systemSleep`, `subagentDelegate`, `accessibility`, `chicagoVision`, `appDiscovery`, `contactsLookup`, `imageAnalysis`, `timerSet`, `semanticVision`, `skillPatch`, `notesTool`) that turned out to have never been covered even in the original 86/94-block battery — found only by auditing all 72 `ToolUBID` cases programmatically rather than trusting the existing "10 remaining gap" claim.
- This document had never been resynced for the private repo's earlier 68→86→94 growth either — the "58 core" figure was already one day stale on the day Version 8 itself was written (the private dataset had reached 94 blocks on 2026-07-31, the day before).
- **Corrected figures: 108 unique headline test blocks** (66 core, up from 58, + 42 case-study, SUPP-TOOL-20..62, up from 10); **72 tools**, correcting the "50+" figure used throughout (verified against `ToolUBID.allCases` in `ToolIDs.swift`).
- Found and recorded (Part VIII.4's new update note) that Part VII.4/VIII.4's own UBID-gap bookkeeping had become internally self-contradictory: VIII.4's own summary table already claimed "0 UBIDs left out of coverage," while the front matter and Part IV role box both still said "10 remain a genuine coverage gap," until this version. Several individual items in that gap list were also already wrong independent of this session's changes: UBID 21 (`calendarEvents`) no longer exists in the codebase at all; UBID 85 (`id3_processor`) and UBIDs 17/37 (`whatsappMessage`/`messengerMessage`) were already tested when the list was last written.
- Per this document's own established practice (Version 8), historical rows and Part VII.4's list itself are left as-written; corrections are recorded as new, dated notes alongside them, not silent rewrites.
- A full historical reconciliation of Part VII/VIII's UBID bookkeeping — which figure was right, when, and where each later one drifted — was explicitly **not** attempted; flagged as a known open follow-up rather than silently closed.
- Personal-info sanitization (`scripts/sanitize_and_publish.py`) was reviewed but not yet run for this dataset revision — the 126-block dataset still lives only in the private source repo pending its first live battery run (k=1 exploratory, per Section 2.6) and a publish pass.

## Version 8 — 2026-08-02

**Block-count correction (self-audit).** The "77 test blocks" figure was inflated: it double-counted 19 SUPP-TOOL-01..19 entries that the methodology document's own Section 13 already marked as "DUPLICATE, see L3-TOOL-xx" / "counted only under L3-TOOL, not run separately." A number cannot be both excluded from counting and included in the headline total.

- **Corrected figure: 68 unique test blocks** (58 core + 10 case-study blocks, SUPP-TOOL-20..29). SUPP-TOOL-01..19 are cross-references to Part IV.b's L3-TOOL-01..19, not additional blocks, and are no longer counted separately.
- All "77" references in `METHODOLOGY.md`/`METHODOLOGY_TR.md` (front matter, Part II role box, Part VIII summary tables, calibration section) corrected to 68. The 19 duplicate stub entries in Section 13 were consolidated into a single mapping table — no content lost, only repeated boilerplate removed.
- `STORY.md`'s account of the first full run was corrected: it had summarized the run as "all 77 defined test blocks" with a 44% pass rate, but the underlying result file (`run_20260701_1603.md`) itself contains a header/table mismatch (header says 71 of 77 tested; its own summary table sums to 80) — the narrative now states this discrepancy explicitly instead of picking one number silently. That run is also now explicitly labeled a k=1 exploratory pass (per Section 2.6), not a statistically meaningful pass rate.
- `STORY.md`'s bibliography claim ("61 sources, every one independently checked") was corrected to match `METHODOLOGY.md`'s own Part IX.2 statement: 60 of 61 were independently web-verified; 1 (Hermes Function-Calling Dataset) was carried over from the source document unverified, and is flagged as such rather than folded into the "verified" count.
- `LICENSE-docs.md`'s attribution example named "Turgay Soysal," inconsistent with the author name used everywhere else in the repo ("Turgay Savacı") — corrected.
- **Bibliography count was also stale:** Part IX.4's "conclusion" still said "40 total references / 39 verified" — a snapshot from before Version 6 added 27 more citations to Part IX.2 (34→61). Corrected to the current total: **67 references** (61 in IX.2 + 6 in IX.3), **66 independently verified**, with the Hermes Function-Calling Dataset remaining the one honestly-flagged exception (as it always was). The original itemized verification list from the earlier pass was kept for traceability, not deleted.
- Historical version rows above (Version 2, Version 6) are left as originally written — they are a dated record of what was believed true at the time, not restated as current fact.

## Version 7 — 2026-07-14

**Result file naming and content schema added (Part II, Section 2.7).**

- Extended the file-naming rule that previously covered only calibration runs (`calibration_<model>_<YYYYMMDD>.md`) to all test runs: `run_<model>_<YYYYMMDD>_k<n>[_<tag>].md` / `.jsonl`.
- Reviewed five industry eval harnesses/tools already cited in the bibliography (Inspect AI, OpenAI Evals, promptfoo, HAL leaderboard, DeepEval) and extracted the common pattern they all share: a run-level metadata header separate from per-sample records, and (in HAL's case) an explicit raw/summary file split.
- Defined a new `.jsonl` result-record schema (`record_type`, `model`, `verdict`, `latency_ms`, `cost_tokens` fields) going forward — historical files were not rewritten.
- Renamed 32 real result files in the working `results/` directory to the new convention (21 via `git mv`, 11 via plain `mv` for files not yet tracked). Model attribution (`qwen3.5-9b`) was verified from the `Model:` field present in every `.md` report from that period, not assumed.

## Version 6 — 2026-07-14

**2025–2026 gap-closing pass — 27 new external citations, all independently web-verified.**

- Added 5 new function-calling benchmarks (ToolSandbox, ComplexFuncBench, ACEBench, StableToolBench, MetaTool), a full τ²-bench section (dual-control, user simulator), TheAgentCompany, Terminal-Bench, SWE-Lancer, MLE-bench, and 6 new security benchmarks (ToolEmu, R-Judge, SafeAgentBench, PrivacyLens, ST-WebAgentBench, Cybench) plus BEAM (long-term memory).
- New Section 6.11: full **OWASP Top 10 for Agentic Applications 2026** (ASI01–ASI10) taxonomy table, cross-mapped to the 6 universal security test blocks. Section 6.12: a coverage-control cross-check against a 40-benchmark safety taxonomy survey (arXiv:2605.16282).
- Section 8.5 expanded with **OWASP MCP Top 10** and MCP supply-chain security methodology.
- 7 new methodology subsections in Section 9: cost/latency (9.5, CLEAR + HAL), production observability (9.6, OTel GenAI semconv + LangSmith/Arize/Langfuse/Weave), eval harness selection guide (9.7), automated red-teaming (9.8, garak/PyRIT/DeepTeam), benchmark reliability & anti-gaming (9.9), multi-agent system testing (9.10), regulatory alignment map (9.11, NIST AI RMF/MITRE ATLAS/EU AI Act/ISO 42001).
- New Section 11.4: coverage cross-check against the IBM ACL 2026 five-perspective agent-evaluation survey (arXiv:2503.16416).
- Bibliography citation count: 34 → 61. One agent-proposed source ("MCP-Atlas benchmark") could not be independently verified and was replaced with the real OWASP MCP Top 10; "CyBench" was corrected to its actual name, "Cybench" (arXiv:2408.08926).

## Version 5 — 2026-07-14

**Scope reframing.** The document's primary identity was redefined from "PheronAgent's own test document" to "a universal agent test methodology, with PheronAgent as one case study." Each of the 58 core blocks in Part II was split into a tool-agnostic **Universal Capability** definition and a concrete **PheronAgent Reference Implementation**. Part 13 and Part IV were explicitly labeled as PheronAgent-specific case study material. The whole document was re-read end to end for internal consistency: table-of-contents/heading mismatches, verification that `RouterHealthTests` genuinely exists in code, reflection of the k=5 run (436 records / 86 tests) in `results/`, and resolution of an internal contradiction in the Hermes citation's verification count. The front matter was restructured into a professional format (what it is → how to use it → table of contents), and the version history table was moved here.

## Version 4 — 2026-07-08

**Five methodological gaps closed** in the document's claim to be usable as a third-party reference: calibration/control-group procedure (Section 2.4 — procedure defined, run itself still pending), inter-rater reliability (2.5), minimum-k rule (2.6), reusable blank templates (`templates/`), and a license (`LICENSE`, CC BY 4.0 for docs + MIT for code).

## Version 3 — 2026-07-01

**Part IX (Bibliography and Verification Method) added.** 26 academic citations consolidated into a single list; 3 (NESTFUL, GAIA, WildClawBench) independently web-verified in this pass. A UBID:22 counting error was corrected.

## Version 2 — 2026-06-30

File-name mismatches and the overlap between Part II and Part III were resolved. 19 of 29 UBID coverage gaps were closed (Section 13 addendum added, total block count 58 → 77). Memory UBID collisions and other issues requiring source-code access were explicitly marked "unresolved" rather than guessed at.

## Version 1 — 2026-06-29

**Origin.** Seven source files (`agent_testing_procedures.md`, `PROTOCOL.md`, `agent_testing_protocol.md`, `tool_testing_protocol.md`, `tool_testing_procedures.md`, `README.md`, and a PDF report) were merged without loss — verified line by line via diff. This same day also saw the first live end-to-end test run: 31 scenarios from `Tests/RouterHealth/scenarios_v2.json` executed against a running instance of the agent, producing the first `run_YYYYMMDD_HHmm.md` result report and surfacing the first real infrastructure gaps (a referenced `RouterHealthTests` class that didn't exist; a deleted `harness.py` runner; a 30s test-runner timeout too short for a 9B local model's ~70–120s planning turns).
