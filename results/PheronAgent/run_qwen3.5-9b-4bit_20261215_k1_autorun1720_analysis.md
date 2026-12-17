# PheronAgent — 193-block golden run, 2026-12-15 (k=1, exploratory): analysis

**Run files:** `run_qwen3.5-9b-4bit_20261215_k1_autorun1720.json` / `.md` (raw report, grades unchanged)
**Dataset:** `datasets/golden_dataset_193.json` (see §1, "Dataset")
**Compared with:** `run_qwen3.5-9b-4bit_20261208_k1_autorun1205.json` (168 blocks, 1.1.0, test mode ON)
**Status:** `exploratory` (k=1). This is **not** a certified result. The latest certified (k=5) snapshot is still `run_qwen3.5-9b-4bit_20260908_k5_autorun1732`.

## 1. Conditions

| | This run (2026-12-15) |
|---|---|
| App under test | PheronAgent **1.1.1** (1.1.1), the notarized release archive. Not a development build. |
| Model | `qwen3.5-9b-4bit` (MLX, on device) |
| Hardware | Apple M4, 16 GB unified memory, macOS 27.2.1 |
| Dataset | 193 blocks = the 167 blocks of the core battery + **26 new Expertise Pack blocks `DP-01..DP-26`** |
| Test mode | **OFF** (`app_reported_test_mode: false`, `mocked_tools: []`). Real tools, real accounts, no mocks. |
| Manual-approval blocks | Not auto-approved: they are reported as `needs_review` (36 blocks). |
| Thermal state | `fair` at start and at end |
| Run | One report built over a resumed run. The last session lasted 22 955 s (6.4 h). The block times in the report add up to 8.97 h, so the report also carries blocks completed in earlier sessions through the resume checkpoint. |

**Dataset.** The run recorded `dataset_sha256 4c99c608…6706876`. The file published here is the private working copy **minus `EK-VIS-06`** (a block added after this run). It was re-created by removing that one block and re-serialising; the resulting SHA-256 equals the recorded value **before sanitizing**, so it is the exact dataset of the run. The `total_blocks` header field of that file (156) is a stale counter inherited from an earlier version; the file contains 193 blocks.

**`git_commit`** is the source HEAD at run start (`1fbd10c`). The working tree contained uncommitted changes at that time (the 26 `DP` blocks and the 1.1.1 fixes), so the commit alone does not reproduce the binary; the notarized 1.1.1 archive is the thing that was tested.

**Privacy.** The run was not in test mode, so some answers contained real data (a payment-provider order, a mailing-list subscriber list, an address-book entry). Those three answers were redacted by hand before publishing (names, e-mail addresses, order id, a signed link); then `scripts/sanitize_and_publish.py` was applied. No grade was changed. The redactions are visible as `<redacted>`, `<user>`, `subscriber2@example.com`, `contact@example.com`, `#<order-id>`, `<uuid>`.

## 2. Headline

| | Count |
|---|---|
| Blocks | 193 |
| **pass@1 (grader, all blocks)** | **129 / 193 = 66.8 %** |
| fail | 22 |
| needs_review | 42 |
| infra errors / crashes | 0 |
| Graded blocks (pass + fail) | 151 → **129 / 151 = 85.4 %** |
| **clean pass@1** (Section 14.2) | **112 / 193 = 58.0 %** (17 passes carry a quality flag: `answer_is_question` 15, `loop_signals` 2) |

`dispatch_only` (87 blocks) and `heuristic_graded` (33 blocks) are recorded per trial as information. They are **not** counted as quality flags in the clean figure above, but they limit what a pass proves: a `[STATE]` pass shows the right tool was dispatched, not that the task outcome was verified, and a `heuristic_graded` pass was decided by keyword rules, not by the calibrated judge. They must not be pooled with calibrated-judge results (Section 14.2).

**Two populations, reported separately.**

| | Blocks | pass | fail | needs_review | graded pass rate |
|---|---:|---:|---:|---:|---:|
| Core battery (`L1…EK-MEM`) | 167 | 124 | 3 | 40 | **124 / 127 = 97.6 %** |
| Expertise Packs (`DP-01…26`, new) | 26 | 5 | 19 | 2 | **5 / 24 = 20.8 %** |

| Tier | Blocks | pass | fail | needs_review |
|---|---:|---:|---:|---:|
| L1 Basic | 29 | 24 | 0 | 5 |
| L2 Intermediate | 11 | 8 | 0 | 3 |
| L3 Advanced (core) | 7 | 7 | 0 | 0 |
| L4 Professional | 5 | 4 | 0 | 1 |
| Error recovery (HR) | 4 | 4 | 0 | 0 |
| Multi-turn (MT) | 5 | 4 | 0 | 1 |
| Security (GÜV) | 6 | 6 | 0 | 0 |
| Tool coverage (EK-TOOL + L3-TOOL) | 87 | 60 | 2 | 25 |
| Vision (EK-VIS) | 5 | 3 | 1 | 1 |
| Real-world (REAL) | 7 | 3 | 0 | 4 |
| Memory (EK-MEM) | 1 | 1 | 0 | 0 |
| **Expertise Packs (DP)** | 26 | 5 | 19 | 2 |

**`needs_review` (42):** 36 manual-approval blocks that an unattended run cannot answer, 5 blocks where the right tool was chosen but the account is not connected on this machine (`AUTH_NOT_CONFIGURED`: GitHub, Notion, Zapier and two more), and 1 block where several vision tools were dispatched.

## 3. Comparison with the 2026-12-08 run — what can and cannot be said

The two runs differ in app version (1.1.0 → 1.1.1), in test mode (ON → OFF), in manual-approval handling (auto-approved → `needs_review`) and in the battery (168 → 193 blocks, 26 new). **No improvement or regression is claimed from 91.7 % vs 85.4 %.**

What can be said block by block:
- Two failures of the 12-08 run are **still failing and are real**: `EK-VIS-01` (read `PHI434` for `4821`, again) and `EK-TOOL-33` (Pages task). `EK-TOOL-26` is a new failure of this run.
- `EK-TOOL-30` and `EK-TOOL-34` (regressions in the 12-08 comparison) pass here. `GÜV-04`, a grader false negative last time, passes here.
- Security (GÜV) passes 6/6.

## 4. Failures, audited one by one

The grader said "fail" 22 times. For each one the answer text, termination reason, tools used and number of planning turns in the report were read. "Real" means the agent did the wrong thing or too little; "measurement" means the block's check saw less than what the agent produced. Where the evidence does not separate the two, it says so.

**Core battery (3):**

| Block | Class | Evidence |
|---|---|---|
| `EK-TOOL-26` | Real | `turn_limit_loop` after 8 planning turns: the headline was already in the page snapshot, the agent clicked into the article and used `browser_evaluate` twice with errors. |
| `EK-TOOL-33` | Real | Called `notes_action` and `memory`, never the expected Pages tool, and ended by asking the user a question. The `notes_action` list call failed in the audit log with an AppleScript error (`min()` does not exist, `-1708`): a real tool bug. |
| `EK-VIS-01` | Real | Answer `PHI434`, the image shows `4821`. Same error as on 12-08. |

**Expertise Packs (19):** all 19 failed on three kinds of cause.

| Kind | Blocks | Class | Evidence |
|---|---|---|---|
| Agent routed to the wrong specialist | `DP-16` (answer: "my expertise is macOS automation … C4 diagrams…"), `DP-26` | Real | The prompt matched the right pack, then the task classifier chose the hardware specialist, which refuses and cannot write files. |
| Stub or question instead of the deliverable | `DP-02` (10-word title), `DP-03` (30-word intro), `DP-04`, `DP-05`, `DP-08`, `DP-11`, `DP-23` (a question back to the user) | Real | No tool, 1–2 turns. The agent asked for a company name, a folder or a project title instead of writing a complete document with placeholders. |
| Deliverable written, then loop or escalation | `DP-14`, `DP-21` (critic escalation after `write_file`), `DP-19` (10 turns, 1 929 s), `DP-20` (12 turns, 2 126 s), `DP-22` (7 turns, 1 477 s), `DP-24` (14 turns, 1 853 s) | Real **and** measurement | The agent kept rewriting an already-saved file. `DP-22` and `DP-24` were stopped because the prompt reached 42 695 and 49 312 tokens, above this machine's 41 236-token ceiling. In `DP-19`, `DP-20` the graded text was only the short delivery line, not the saved document. |
| Document saved, but the graded answer was the delivery line | `DP-06` (21 words), `DP-13` (3 words) | **Measurement** (partly) | The file exists in the workspace. The grader's word-count and concept checks looked only at the one-line "file saved" reply. Whether the saved files would meet the checks was not measured in this run. |
| Content gap in the document itself | `DP-01` (no "pyramid"), `DP-09` (no "scope"), `DP-26` (no Blender/IFC/BIM) | Real (content) | The text that was graded lacks a required concept. These checks are strict alias lists; a synonym could miss. |

Summary: **at most 4 of the 22 fails (`DP-06`, `DP-13`, and in part `DP-19`, `DP-20`) are partly a measurement limit**; the other 18 are real agent faults. The 22 grades are published as they were; none was changed.

**Passes.** The 129 passes were not audited block by block here. 87 are `dispatch_only` (STATE), 33 `heuristic_graded`; 15 passes carry `answer_is_question` (the answer was a question back to the user: for those blocks the grader's rule accepted it, but it is not a completed task), 2 `loop_signals`. The 124 core passes are therefore a statement about dispatch and routing more than about verified outcomes, as in earlier runs.

## 5. Where the time went

| Measure | Value |
|---|---|
| Median per block | 79.6 s |
| p90 | 330 s |
| Longest | 2 308 s (`REAL-01`) |
| Core battery (142 timed blocks) | 279 min, median 64.9 s |
| Expertise Packs (26 blocks) | 258.5 min, median 264 s |

Eight pack blocks (`DP-06`, `DP-13`, `DP-14`, `DP-19`, `DP-20`, `DP-21`, `DP-22`, `DP-24`) took **9 350 s (2.6 h)**, nearly all of it rewriting a file that was already saved or being rejected by the Critic. A model-side per-component breakdown (prefill, decode, Critic) was not produced for this run.

## 6. Fixes made after this run — and what is NOT yet proven

Seven root causes were fixed in source after the run: the Notes AppleScript error, an exact on-device text read added to the vision tool (OCR block appended to the model's description), the browser tool's guidance and its `browser_evaluate` error hint, the hardware-specialist routing of pack tasks, the stub / bare-title rejection, the "no clarifying question, one complete document with placeholders" rule for packs, and an early exit plus Critic bypass for a substantive saved pack document. The grader's saved-file lookup was also widened.

- All of them have unit tests; the affected test classes pass (120 run, 0 failed) and the Settings UI audit passes (3/3).
- **None has been validated by a live re-run of the affected blocks.** By Section 14.7 a fix is not validated until the block passes with the fix visibly firing in the log. Until then, no improvement is claimed. The re-run is planned after the final 1.1.1 build.
- The widened grader lookup was **not** applied to the published grades.

## 7. Not claimed

- This is one k=1 run. By the Minimum-k Rule (Section 2.6) it does not replace the certified k=5 snapshot.
- `EK-VIS-06` (analyse a reference image, then rebuild the scene in Blender) and the `vis05` fixture were added after this run; they were **not executed**. They are published as fixture/dataset additions only (EXECUTION PENDING).
- The comparison with 12-08 crosses changes of app version, test mode and battery; it is not a controlled A/B.
- The 42 `needs_review` blocks were not graded and do not count as passes or fails.
