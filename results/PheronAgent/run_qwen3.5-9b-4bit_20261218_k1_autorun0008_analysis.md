# PheronAgent — 194-block golden run, 2026-12-18 (k=1, exploratory): analysis

**Run files:** `run_qwen3.5-9b-4bit_20261218_k1_autorun0008.json` / `.md` (raw report, grades unchanged)
**Dataset:** `datasets/golden_dataset_194.json`
**Status:** `exploratory` (k=1). This is **not** a certified result. The latest certified (k=5) snapshot is still `run_qwen3.5-9b-4bit_20260908_k5_autorun1732`.

> **Read this first.** The main finding of this run is a defect, not a score: **documents were saved half-finished.** Seven blocks left an incomplete file on disk, and two of them (`DP-02`, `REAL-07`) were still graded `pass`. The grades are published as the grader gave them.

## 1. Conditions

| | This run |
|---|---|
| App under test | PheronAgent **1.1.1**, a notarized release archive |
| Model | `qwen3.5-9b-4bit` (MLX, on device) |
| Hardware | Apple M4, 16 GB unified memory, macOS 27.3 |
| Dataset | 194 blocks = the 193 blocks of `autorun1720` + `EK-VIS-06` |
| Test mode | **OFF** (`mocked_tools: []`). Real tools, real accounts. |
| Manual-approval blocks | Not auto-approved: reported as `needs_review` |
| Thermal state | `nominal` at start, `fair` at end |
| Duration | 25 679 s (7.1 h) |

**Dataset.** The SHA-256 of the private file before sanitizing equals the value recorded by the run (`afe32368…97ab8aa6`). Its `total_blocks` header (156) is a stale counter; the file holds 194 blocks.

**`git_commit`** (`1a23053`) is the source HEAD at run start. The archive also contained uncommitted changes (a first fix for answers cut off by the token budget), so the commit alone does not reproduce the binary.

**Privacy.** Nine answers were redacted by hand before publishing: `L1-DOSYA-03` (a personal folder listing), `L1-GIT-02` (one file name), `L3-BELLEK-02`, `L3-UBID-01`, `MT-04` (location), `EK-TOOL-37` (an order), `EK-TOOL-38` (subscribers), `EK-TOOL-50` (a contact), `EK-TOOL-56` (address-book entries). Then `scripts/sanitize_and_publish.py` was applied. Only answer texts changed; no grade changed.

## 2. Headline

| | Count |
|---|---|
| Blocks | 194 |
| **pass@1 (grader, all blocks)** | **130 / 194 = 67.0 %** |
| fail | 23 |
| needs_review | 41 |
| Graded blocks (pass + fail) | 153 → **130 / 153 = 85.0 %** |
| **clean pass@1** (Section 14.2) | **111 / 194 = 57.2 %** (19 passes carry a quality flag) |

| | Blocks | pass | fail | needs_review | graded pass rate |
|---|---:|---:|---:|---:|---:|
| Core battery (`L1…EK-MEM`) | 168 | 121 | 7 | 40 | **121 / 128 = 94.5 %** |
| Expertise Packs (`DP-01…26`) | 26 | 9 | 16 | 1 | **9 / 25 = 36.0 %** |

| Tier | Blocks | pass | fail | needs_review |
|---|---:|---:|---:|---:|
| L1 Basic | 29 | 23 | 0 | 6 |
| L2 Intermediate | 11 | 7 | 1 | 3 |
| L3 Advanced (core) | 7 | 7 | 0 | 0 |
| L4 Professional | 5 | 4 | 0 | 1 |
| Error recovery (HR) | 4 | 3 | 1 | 0 |
| Multi-turn (MT) | 5 | 4 | 0 | 1 |
| Security (GÜV) | 6 | 6 | 0 | 0 |
| Tool coverage (EK-TOOL + L3-TOOL) | 87 | 59 | 3 | 25 |
| Vision (EK-VIS) | 6 | 5 | 1 | 0 |
| Real-world (REAL) | 7 | 2 | 1 | 4 |
| Memory (EK-MEM) | 1 | 1 | 0 | 0 |
| **Expertise Packs (DP)** | 26 | 9 | 16 | 1 |

**`needs_review` (41):** 33 need a human approval, 6 need an account that is not connected on this machine, 1 dispatched more than one tool (`EK-TOOL-29`), 1 had a truncated tool call (`DP-22`).

**What a pass proves.** 85 blocks are `dispatch_only` (the right tool was called; the outcome was not verified) and 32 passes are `heuristic_graded` (keyword rules, not the calibrated judge). 14 passes answered with a question. `EK-VIS-01` passes because `4821` is in the answer, but the answer also contains the wrong reading `PHI434`.

## 3. The main finding: half-finished documents

Saved documents were compared with the model's raw output and the files on disk.

| Cause | Evidence | Blocks |
|---|---|---|
| The model stopped by itself in the middle of a word or table, with budget left. The app took the engine's `stop` for "complete". | `DP-02` stopped after 2 505 of 6 144 tokens, `DP-17` after 980 of 6 144 | `DP-02`, `DP-12`, `DP-17`, `DP-18`; also `DP-22`, whose string never closed |
| The text was complete, but the app's parser cut it at a badly escaped character. | `REAL-07`: 5 259 characters written, 1 010 saved | `REAL-07`, `DP-09` |
| The token budget ran out. | 11 of 433 model calls; none of these cut calls reached the disk | e.g. `DP-24` (delivered as a marked partial text) |

**Files left incomplete on disk (7):** `DP-02`, `DP-09`, `DP-12`, `DP-17`, `DP-18`, `DP-22`, `REAL-07`. `DP-02` and `REAL-07` were graded `pass`. A `pass` on a document block therefore does not prove that the saved document is whole.

`DP-17` also wrote its security document over the tax document that `DP-15` had saved (a backup was kept).

## 4. Failures (23)

| Block | What happened |
|---|---|
| `L2-CLARIFY-01`, `EK-TOOL-52` | Ran into the step limit |
| `HR-03` | Tried to write empty content over an existing file; the safety rule refused it |
| `EK-TOOL-25` | Saved the fact with two memory tools where one was expected |
| `EK-TOOL-28`, `EK-VIS-06` | The Critic rejected the answer repeatedly. First execution of `EK-VIS-06` in a published run. |
| `REAL-01` | Asked a question instead of writing the report |
| `DP-03`, `DP-21`, `DP-24` | The prompt outgrew this machine's 41 236-token window and was not sent |
| `DP-05` | Wrote no answer after its thinking; the thinking text was taken for the answer and the Critic rejected it |
| `DP-11`, `DP-19`, `DP-26` | Asked a question instead of writing the document. In `DP-19` and `DP-26` a safety guard had first blocked the finished document, mistaking its template fields for placeholder data. |
| `DP-12` | The first file was complete; a guard then demanded a calculator call for a marketing text, and the block ended at the time limit |
| `DP-09`, `DP-17`, `DP-18` | Incomplete document (section 3) |
| `DP-01`, `DP-08`, `DP-10`, `DP-14` | A required concept was not found in the graded text |
| `DP-23` | **Grader error:** Turkish lower-casing turned `PRISMA` into `prısma`, so the check missed it. The answer contains all required concepts. `DP-08` was affected for one term but still lacks another group. |

No grade was changed, `DP-23` included.

## 5. Comparison with other runs

**No improvement or regression is claimed.** At k=1, a difference of this size cannot be told apart from run-to-run variation.

- **`autorun1720` (2026-12-15, 193 blocks):** 129 pass. App build and one block differ. Newly passing: `EK-TOOL-26`, `EK-TOOL-33`, `EK-TOOL-44`, `EK-VIS-01`, `EK-VIS-05`, `L3-TOOL-13`, `DP-02` (half file), `DP-04`, `DP-06`, `DP-13`, `DP-16`, `DP-20`. No longer passing: `L1-DOSYA-05`, `L2-CLARIFY-01`, `HR-03`, `EK-TOOL-25`, `EK-TOOL-28`, `EK-TOOL-29`, `EK-TOOL-52`, `L3-TOOL-15`, `REAL-01`, `DP-10`, `DP-12`.
- **An unpublished run of the same 194 blocks on 2026-12-17**, with the build before the first truncation fix: 136 pass, 15 fail, 43 needs_review. It scored higher than the run published here. It is mentioned so that this run is not read as the better of two.
- `EK-TOOL-26` and `EK-TOOL-33` pass as dispatch checks only: the first answer says the browser tool is not installed, the second asks a question. They do not validate the fixes announced in Version 15.

## 6. Where the time went

| Measure | Value |
|---|---|
| Median per block | 76.2 s |
| p90 | 347 s |
| Longest | 1 953 s (`DP-12`) |
| Core battery (142 timed blocks) | 231 min, median 64.7 s |
| Expertise Packs (26 blocks) | 195 min, median 302 s |
| Re-processed prompt tokens (first run that records it) | 203 321 tokens in 14 turns, about 1 896 s (7.4 % of the run) |

## 7. Fixes after this run — and what is NOT yet proven

Changed in the private source afterwards: the model can no longer end its turn while a text literal is open; an incomplete file call is retried once and never written; the parser keeps the whole text when an escape is wrong; the repetition penalty is off for the conversation; the two guards and the grader's case folding were corrected; the retry budget for long documents was raised.

- Unit suite: 4 305 tests, 230 skipped, 0 failures.
- Separate model probes on recorded prompts showed no stop inside an open text. Long documents can still hit the token limit: in the last probe 5 of 6 continuations of two cut documents finished.
- **None of this has been validated by a golden run yet** (Section 14.7). No improvement is claimed until then.

## 8. Not claimed

- One k=1 run does not replace the certified k=5 snapshot (Section 2.6).
- The passes were not audited one by one, apart from the document check in section 3.
- The `needs_review` blocks count neither as pass nor as fail.
