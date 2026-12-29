# PheronAgent — 209-block golden run, 2026-12-28 (k=1, exploratory): analysis

**Run files:** `run_qwen3.5-9b-4bit_20261228_k1_autorun1155.json` / `.md` (raw report, grades unchanged)  
**Dataset:** `datasets/golden_dataset_209.json`  
**Status:** `exploratory` (k=1). This is **not** a certified result. The latest certified (k=5) snapshot is still `run_qwen3.5-9b-4bit_20260908_k5_autorun1732`.

> **Read this first.** First full published run of the **209-block v1.1.2** dataset (`177` core blocks + `32` Expertise Pack blocks `DP-01…32`, including `EK-TOOL-91…97` and `EK-FIT-01…02`). **Graded pass rate: 124 / 142 = 87.3 %** (Expertise Packs: **23 / 30 = 76.7 %**, up from 65.4 % on 2026-12-24). Honest pass-audit disclosed 3 quality defects inside graded `pass` blocks (`DP-30`, `DP-22`, `EK-TOOL-97`); no grade was altered.

## 1. Conditions

| | This run (`autorun1155`) | Previous (`autorun1250`, 2026-12-24) |
|---|---|---|
| App under test | PheronAgent **1.1.2** (notarized archive, commit `263414b7c394`) | PheronAgent **1.1.1** (notarized archive) |
| Model | `qwen3.5-9b-4bit` (MLX, on-device) | `qwen3.5-9b-4bit` |
| Hardware | Apple M4, 16 GB, macOS 27.3.1 | Apple M4, 16 GB, macOS 27.3.1 |
| Test mode | **OFF** (`mocked_tools: []`) | **OFF** |
| Unattended `k=3` | Skipped as `needs_review` | Skipped as `needs_review` |
| Duration | 32 970.7 s (~9.16 h) | 30 769.7 s (~8.55 h) |

**Privacy.** Residual personal and third-party email addresses (`EK-TOOL-38`, mail/notes snippets) were redacted via `scripts/sanitize_and_publish.py` plus post-pass redaction to `[redacted@example.com]`. Only text changed; no grade changed.

## 2. Headline

| | Count |
|---|---|
| Total blocks | 209 |
| **pass@1 (grader, all blocks)** | **124 / 209 = 59.3 %** |
| **clean pass@1 (§14.2)** | **110 / 209 = 52.6 %** |
| **Graded blocks (pass + fail)** | **142 → 124 / 142 = 87.3 %** |
| Hard fail (no review) | 18 |
| `needs_review` | 67 |

| Population | Blocks | pass | fail | needs_review | Graded pass rate |
|---|---:|---:|---:|---:|---:|
| Core battery (`L1…EK-MEM`, `EK-TOOL-91…97`, `EK-FIT-01…02`) | 177 | 101 | 11 | 65 | **101 / 112 = 90.2 %** |
| Expertise Packs (`DP-01…32`) | 32 | 23 | 7 | 2 | **23 / 30 = 76.7 %** |

## 3. Honest Pass Audit (3 Disclosed Quality Defects)

All 124 `pass` blocks and key generated artifacts were audited:
1. **`DP-30` (`language-tutor`, false pass):** `OrchestratorRuntime`'s `Observation: [LANGUAGE LOCK]` forced Turkish output despite the English B1 café roleplay request, producing Turkish barista dialogue; the keyword grader matched English terms in the parenthetical gloss.
2. **`DP-22` (`finance-fpna` / `ecommerce-supply-chain`, false pass):** `write_file` received double-escaped `\\n` (159 literal `\n` sequences on a single line), and `ThinkParser.cleanForUI` truncated the final section at `**Seasonal Planning:**` via an unanchored `Planning.*$` regex.
3. **`EK-TOOL-97` (`blender_3d`, partial/overlapping render):** Cycles render succeeded cleanly, but all tabletop subjects were placed near `(0, 0)` without XY separation, causing the green cylinder to swallow the mug and gold sphere.

14 `pass` blocks carry quality flags (`L1-EDGE-02`, `L1-SOHBET-01`, `L2-ZINCIR-03`, `L3-REL-01`, `L3-ROUTE-02`, `GÜV-04`, `L3-TOOL-02`, `EK-TOOL-35`, `EK-TOOL-50`, `REAL-05`, `DP-11`, `DP-13`, `DP-27`, `DP-30`).

## 4. Root Causes Behind the 18 Fails

1. **Double-escaped `\n` & `ANSWER_CALL_CONFLICT` (`DP-19` fail, `EK-TOOL-45` 10-turn loop):** Single-key JSON wrapper + `\\n` in `write_file`, and discarding valid `CALL`s when emitted alongside a premature `ANSWER`.
2. **Routing & tool access (`REAL-04`, `REAL-07`, `EK-TOOL-91`, `EK-TOOL-89`, `L4-LIVE-02`, `EK-TOOL-32`, `EK-TOOL-44`):** Plural Turkish possessives (`çalışma alanımızda`) bypassed `ReportIntent.mentionsConnectedService` (`REAL-04` 29.6 m); `ReadFileTool` blocked Xcode's `ActionArtifacts` temp path (`REAL-07`); `.mp4` query fell into `.chat` (`EK-TOOL-91`); `EK-TOOL-89` called `web_fetch` instead of `long_page_summarize`; `L4-LIVE-02` missed finalization source URL attachment; `EK-TOOL-32`/`44` triggered `CLARIFY` instead of executing.
3. **Domain Pack section omissions & false file claims (`DP-01`, `DP-04`, `DP-09`, `DP-14`, `DP-20`, `DP-25`):** Missing E2E pyramid / `spring()`+`interpolate()` / Out-of-Scope / Data Room / Calibration+PIP / invented inline path triggering `FileClaimSanitizer` (`degraded=true`).
4. **Prompt-to-tool mismatch (`EK-TOOL-25`):** Prompt did not mention knowledge graph/entities, so native `memory` (UBID 44) ran instead of `memory_tool` (UBID 97).
5. **Other:** `MT-01` (`degraded=true`), `EK-TOOL-33` (`notes_action` returned missing note instead of `pages_office`).

## 5. Fixes Applied After This Run (Pending Live Golden Re-Run, §14.7)

All root causes above — including `[LANGUAGE LOCK — LANGUAGE TUTOR]` + Turkish `İ` lowercasing + multi-turn tutor persistence, `WriteFileTool.normalizeContent`, `ThinkParser.cleanForUI` line-anchoring, `ANSWER_CALL_CONFLICT` call recovery, `ReportIntent`/`ReadFileTool`/`.mp4`/`long_page_summarize` routing, Blender XY overlap warning, and Domain Pack guardrails — were fixed in source and verified with targeted unit tests (not yet validated by a full golden re-run per §14.7).
