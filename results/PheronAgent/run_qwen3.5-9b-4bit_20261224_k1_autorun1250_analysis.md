# PheronAgent — 194-block golden run, 2026-12-24 (k=1, exploratory): analysis

**Run files:** `run_qwen3.5-9b-4bit_20261224_k1_autorun1250.json` / `.md` (raw report, grades unchanged)
**Dataset:** `datasets/golden_dataset_194.json`
**Status:** `exploratory` (k=1). This is **not** a certified result. The latest certified (k=5) snapshot is still `run_qwen3.5-9b-4bit_20260908_k5_autorun1732`.

> **Read this first.** Compared to the 2026-12-18 run (`autorun0008`), **Expertise Pack graded pass rate jumped from 36.0 % (9/25) to 65.4 % (17/26)**, and **zero hallucinated passes** were found in a full audit of all 114 `pass` blocks. Twenty-seven `k=3` blocks were skipped in unattended mode (`0.0 s`, `needs_review`), leaving 131 graded blocks (114 pass, 17 fail) plus 1 `infra_error` (`REAL-01`).

## 1. Conditions

| | This run (`autorun1250`) | Previous (`autorun1934`, 2026-12-23) | Baseline (`autorun0008`, 2026-12-18) |
|---|---|---|---|
| App under test | PheronAgent **1.1.1** (notarized archive) | PheronAgent **1.1.1** | PheronAgent **1.1.1** |
| Model | `qwen3.5-9b-4bit` (MLX, on-device) | `qwen3.5-9b-4bit` | `qwen3.5-9b-4bit` |
| Hardware | Apple M4, 16 GB, macOS 27.3.1 | Apple M4, 16 GB | Apple M4, 16 GB, macOS 27.3 |
| Test mode | **OFF** (`mocked_tools: []`) | **OFF** | **OFF** |
| Unattended `k=3` | Skipped as `needs_review` (27 blocks) | Skipped as `needs_review` | Executed |
| Duration | 30 769.7 s (~8.55 h) | — | 25 679 s (~7.1 h) |

**Privacy.** Residual third-party email addresses in `EK-TOOL-38` (`Kit`) were redacted by hand after running `scripts/sanitize_and_publish.py`. Only response text changed; no grade changed.

## 2. Headline

| | Count |
|---|---|
| Total blocks | 194 |
| **pass@1 (grader, all blocks)** | **114 / 194 = 58.8 %** |
| **Graded blocks (pass + fail)** | **131 → 114 / 131 = 87.0 %** |
| Hard fail (no review) | 17 |
| `needs_review` | 63 (27 unattended `k=3` skipped, 23 auth/env missing, 8 approval cards, 1 `infra_error` `REAL-01`, 4 env-state) |

| Population | Blocks | pass | fail | needs_review | Graded pass rate |
|---|---:|---:|---:|---:|---:|
| Core battery (`L1…EK-MEM`) | 168 | 97 | 8 | 63 | **97 / 105 = 92.4 %** |
| Expertise Packs (`DP-01…26`) | 26 | 17 | 9 | 0 | **17 / 26 = 65.4 %** |

## 3. Audit of All 114 Passes (Zero Hallucinations)

Every `pass` block was scanned for tool errors, truncation flags, short stubs, and wrong-tool leaks:
- **0 fabricated/hallucinated passes.** No block claimed success after a failed tool call.
- **7 flagged passes:** `DP-19` leaked an unnecessary `perplexity_tool` call before writing `infra_plan.md` (461 s); 5 passes hit `generation_stop_length` (`DP-05`, `DP-14`, `REAL-07`, `L1-GIT-02`, `L3-TOOL-01`); `EK-TOOL-50` hit `loop_signals` before honestly reporting no memory match.

## 4. Six Root Causes Behind the 17 Fails (+ 1 Timeout)

1. **`perplexity_tool` leakage without an API key (`DP-15` fail, `DP-19` 461 s):** `perplexity_tool` was offered every turn even without a configured API key; `DP-15` aborted after a missing-key error without writing the tax checklist.
2. **Local MCP `uvx`/`npx` PATH resolution & post-error hallucination (`EK-TOOL-24`, `EK-TOOL-25`, `EK-TOOL-26`, `L3-TOOL-16`):** GUI-launched app lacked Homebrew/user bin dirs in `MCPGateway` `PATH`; in `EK-TOOL-26`, after `browser_tool` failed to start, the model fabricated an Apple news headline.
3. **Wrong dependency hallucination (`EK-TOOL-39`):** Model refused Linear without calling a tool, falsely claiming GitHub must be connected first.
4. **Subagent loop & 1-hour prefill stall (`EK-TOOL-52` 19 turns, `REAL-01` 3 600 s `infra_error` at 187 K prefill tokens).**
5. **Domain Pack truncation & omitted sub-sections (`DP-01`, `DP-07`, `DP-09`, `DP-11`, `DP-16` 27 K chars, `DP-18` 56 words, `DP-21`, `DP-26`).**
6. **Grader false-fails after unverified URL stripping (`L4-LIVE-03`, `EK-TOOL-45`):** Both answered accurately using live tools, but `CitationGrounding` left an empty `()` and an explanatory note that tripped the grader.

## 5. Fixes Applied After This Run

All 6 root causes were fixed in source and verified with unit tests (`GoldenFixRegressionTests`, 58/58 targeted unit tests passing, not yet validated by a full golden re-run per Section 14.7):
- Suppress `perplexity_tool` unless explicitly requested or configured outside Domain Pack tasks.
- Augment `PATH` in `MCPGateway.connectStdio` (`/opt/homebrew/bin`, `~/.local/bin`, `~/.nvm`, etc.) and add explicit `[STOP]` non-fabrication directives on MCP startup errors.
- Clarify `linear_tool` standalone dependency in `CapabilityGapCatalog`.
- Enforce complete-all-sections and concise-budget rules in `DomainPackRegistry.buildDomainContext`.
- Strip empty `()` and `[]()` artifacts in `CitationGrounding.removing`.
