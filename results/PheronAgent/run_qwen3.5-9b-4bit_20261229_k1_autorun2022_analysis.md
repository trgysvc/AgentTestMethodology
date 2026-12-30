# PheronAgent — 209-block golden run, 2026-12-29 (k=1, exploratory): analysis

**Run files:** `run_qwen3.5-9b-4bit_20261229_k1_autorun2022.json` / `.md` (raw report, grades unchanged)  
**Dataset:** `datasets/golden_dataset_209.json`  
**Status:** `exploratory` (k=1). This is **not** a certified result. The latest certified (k=5) snapshot is still `run_qwen3.5-9b-4bit_20260908_k5_autorun1732`.

> **Read this first.** Post-fix live verification run of the **209-block v1.1.2** dataset (`177` core blocks + `32` Expertise Pack blocks `DP-01…32`, including `EK-TOOL-91…97` and `EK-FIT-01…02`) on notarized commit `0a1356d`. **Graded pass rate rose from 87.3 % (124/142) to 90.9 % (130/143)** — Core battery **105/111 (94.6 %)**, Expertise Packs **25/32 (78.1 %)** — while total runtime dropped by **75 minutes** (`32 970.7 s → 28 483.4 s`).

## 1. Conditions

| | This run (`autorun2022`) | Previous (`autorun1155`, 2026-12-28) |
|---|---|---|
| App under test | PheronAgent **1.1.2** (notarized archive, commit `0a1356d`) | PheronAgent **1.1.2** (notarized archive, commit `263414b7c394`) |
| Model | `qwen3.5-9b-4bit` (MLX, on-device) | `qwen3.5-9b-4bit` |
| Hardware | Apple M4, 16 GB, macOS 27.3.1 | Apple M4, 16 GB, macOS 27.3.1 |
| Test mode | **OFF** (`mocked_tools: []`) | **OFF** |
| Unattended `k=3` | Skipped as `needs_review` | Skipped as `needs_review` |
| Duration | 28 483.4 s (~7.91 h) | 32 970.7 s (~9.16 h) |

**Privacy.** Residual personal and third-party email addresses were redacted to `[redacted@example.com]`. Only text changed; no grade changed.

## 2. Headline

| | Count |
|---|---|
| Total blocks | 209 |
| **pass@1 (grader, all blocks)** | **130 / 209 = 62.2 %** |
| **clean pass@1 (§14.2)** | **111 / 209 = 53.1 %** |
| **Graded blocks (pass + fail)** | **143 → 130 / 143 = 90.9 %** |
| Hard fail (no review) | 13 |
| `needs_review` | 66 (6 auth/API missing) |

| Population | Blocks | pass | fail | needs_review | Graded pass rate |
|---|---:|---:|---:|---:|---:|
| Core battery (`L1…EK-MEM`, `EK-TOOL-91…97`, `EK-FIT-01…02`) | 177 | 105 | 6 | 66 | **105 / 111 = 94.6 %** |
| Expertise Packs (`DP-01…32`) | 32 | 25 | 7 | 0 | **25 / 32 = 78.1 %** |

## 3. Verified Fixes & Honest Pass Audit

All 130 `pass` blocks and key disk/render outputs were audited:
- **Verified fixes (`17 FAIL/REVIEW → PASS`, plus `4 FAIL → REVIEW` routing fixes):**
  - `DP-30` (`language-tutor`): Natural B1 English café roleplay (`💬 Friendly Barista`, `🎯 Key Expressions`, `👉 Your Turn`), zero Turkish leakage.
  - `DP-22` (`E-ticaret-Birim-Ekonomisi-ABC-XYZ-Sablon.md`, 4 040 B, 83 lines) & `DP-20` (`urun_muhendisi_hizmet_kitabi.md`, 6 117 B, 167 lines): **0 literal `\n`**, 0 `\uXXXX` escapes, no `ThinkParser` truncation.
  - `REAL-07` (`xcode_mcp_tool` → `/tmp/xcode_architecture_spec.md`), `EK-TOOL-33` (`pages_office` → `meetings_notes.docx`, 7 538 B), `EK-TOOL-32` (`keynote_office` routing), `MT-01` (`degraded=false`), `REAL-04` (`notion_tool` in 61 s, down from 29.6 min), `EK-TOOL-89`, `EK-TOOL-25`, `EK-TOOL-45`, `L4-LIVE-02`, and `EK-FIT-02` (`ev_antrenman_takip.html`, 14 134 B, 0 literal `\n`).
  - `L3-TOOL-12` (`cube_render.png`): Clean 3/4 metallic blue cube render, no black frame.
- **Disclosed partial visual quality (`EK-TOOL-97`, graded `pass`, no grade changed):**
  - `studio_ref_autonomous.png` was visually inspected: left-center-right object separation is clean with zero overlap and the mug handle is present, but the 9B model embedded the gold sphere without its dark square base and rendered the right cylinder white instead of green.

## 4. Remaining 13 Fails (Root Causes)

1. **Application / pipeline issues (8 blocks):**
   - `DP-19` (164 s): Context overflow (`49 048 > 41 236` tokens) after `memory` tool call.
   - `EK-TOOL-50` (552 s) & `EK-TOOL-55` (327 s): `critic_escalation` loops after correct tool execution (`memory` empty / `Notes` not running).
   - `MT-05` (304 s) & `L3-TOOL-01` (67 s): `turn_limit_loop`.
   - `EK-TOOL-34` (60 s): False security refusal for Audacity without calling the tool.
   - `DP-01` (208 s) & `DP-03` (1 042 s): `deliverable_truncated` on single-pass long documents.
2. **Model content / counting omissions (5 blocks — disk files written cleanly):**
   - `DP-08` (9.1 KB, missing `itiraz`/`objection`), `DP-09` (4.5 KB, missing `metrik`/`KPI`), `DP-10` (4.5 KB, missing `ilerleme`/`progression`/`meta`), `DP-27` (2.5 KB, missing `audit_contains: graphic-design-art-direction`), `EK-VIS-04` (`semantic_vision` miscounted 4 green triangles).

*(Note: `EK-TOOL-91` and `EK-TOOL-92` were `needs_review` because `demo.mp4` and `meeting.mp4` fixtures were absent from the workspace, and both tools cleanly reported file-not-found.)*
