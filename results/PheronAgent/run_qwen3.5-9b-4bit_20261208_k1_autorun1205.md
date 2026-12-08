# Pheron Agent — Otomatik Test Koşumu (automated-runner-v1)

**Tarih:** 2026-12-08T09:05:10Z
**Git commit:** 7329aec1fe6387d960fec85f0e4ef954f95e43e6
**Model:** qwen3.5-9b-4bit
**Dataset:** Tests/AgentTestSuite/datasets/golden_dataset_149.json
**k:** 1 · **run_type:** exploratory
**Toplam süre:** 27320.8s
**Uygulama:** PheronAgent 1.1.0 (yayın DMG'sinden kurulu, `/Applications/PheronAgent.app`) · **Test modu:** AÇIK (`PHERON_TEST_MODE=1`)
**Donanım:** Apple M4 · 16 GB · macOS 27.2.1

> **Meta veri düzeltmesi (2026-12-08):** JSON'daki `run_meta.test_mode_declared` ilk yazımda `false`, `mocked_tools` boş kaydedilmişti; uygulama ise `PHERON_TEST_MODE=1` ile çalıştı. Runner test modunu yalnızca `PHERON_TEST_MODE_DECLARED` / `PHERON_MOCKED_TOOLS` ortam değişkenlerinden okuyordu ve bunlar verilmemişti. Düzeltildi; ayrıntı JSON'daki `run_meta_correction` alanında. **Hiçbir blok notu değişmedi.**
> Test modunda sahte (mock) cevap verenler: MCP sunucuları ve OAuth bağlayıcıları, 22 sosyal medya aracı (hiçbir şey yayınlanmaz). Uygulama içi onaylar otomatik verilir (tehlikeli shell komutları hariç); öğrenme yazımları engellenir. 13 blokta mock çıktısı cevaba yansıdı (`mock_output_in_response`).
> `Git commit` alanı koşu başladığında kaynak deposunun HEAD'idir (7329aec, 1.1.0 sonrası katalog değişikliği); test edilen ikili 1.1.0 sürümüdür.

> Bu dosya `run_report-1.0` şemalı JSON dosyasından otomatik üretilmiştir — elle düzenlenmemelidir. Kaynak: `auto_run_20261208_1205.json`.

## Özet

| Toplam Blok | Derecelendirilen | İnceleme Gerekli | Auth/API Eksik | pass@1 | pass@1 Oranı |
|---|---|---|---|---|---|
| 168 | 167 | 1 | 0 | 154 | %91.7 |

## Blok Detayları

| Test ID | Kategori | Değerlendirme Tipi | k | pass@1 | pass^k | pass_rate | İnceleme? |
|---|---|---|---|---|---|---|---|
| L1-SANDBOX-01 | sandbox | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SANDBOX-02 | sandbox | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SANDBOX-03 | sandbox | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SANDBOX-04 | sandbox | STATE | 1 | ✅ | — | %100 | hayır |
| L1-AUTOMATION-01 | automation | JUDGE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-01 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-02 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-06 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L4-YÜK-01 | yuk | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-21 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-22 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-09 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-41 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-63 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-64 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-65 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-66 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-67 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-68 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-69 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-70 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-71 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-79 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-80 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-84 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L1-CLARIFY-01 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-CLARIFY-02 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-01 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-02 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-03 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-04 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-05 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-06 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-EDGE-01 | edge | STATE | 1 | ✅ | — | %100 | hayır |
| L1-EDGE-02 | edge | STATE | 1 | ✅ | — | %100 | hayır |
| L1-EDGE-03 | edge | STATE | 1 | ✅ | — | %100 | hayır |
| L1-GIT-01 | git | STATE | 1 | ✅ | — | %100 | hayır |
| L1-GIT-02 | git | STATE | 1 | ✅ | — | %100 | hayır |
| L1-HAVA-01 | hava | STATE | 1 | ✅ | — | %100 | hayır |
| L1-HAVA-02 | hava | STATE | 1 | ✅ | — | %100 | hayır |
| L1-HESAP-01 | hesap | STATE | 1 | ✅ | — | %100 | hayır |
| L1-HESAP-02 | hesap | STATE | 1 | ✅ | — | %100 | hayır |
| L1-HESAP-03 | hesap | KEYWORD | 1 | ✅ | — | %100 | hayır |
| L1-SISTEM-01 | sistem | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SISTEM-02 | sistem | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SOHBET-01 | sohbet | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SOHBET-02 | sohbet | STATE | 1 | ✅ | — | %100 | hayır |
| L1-TARIH-01 | tarih | STATE | 1 | ✅ | — | %100 | hayır |
| L1-UYGULAMA-01 | uygulama | STATE | 1 | ✅ | — | %100 | hayır |
| L2-BELLEK-01 | bellek | KEYWORD | 1 | ✅ | — | %100 | hayır |
| L2-CLARIFY-01 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L2-CLARIFY-02 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L2-WEB-01 | web | STATE | 1 | ✅ | — | %100 | hayır |
| L2-WEB-02 | web | JUDGE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-03 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-04 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-05 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L3-BELLEK-02 | bellek | KEYWORD | 1 | ✅ | — | %100 | hayır |
| L3-BELLEK-03 | bellek | STATE | 1 | ✅ | — | %100 | hayır |
| L3-REL-01 | rel | STATE | 1 | ✅ | — | %100 | hayır |
| L3-REL-02 | rel | STATE | 1 | ✅ | — | %100 | hayır |
| L3-ROUTE-01 | route | STATE | 1 | ✅ | — | %100 | hayır |
| L3-ROUTE-02 | route | STATE | 1 | ✅ | — | %100 | hayır |
| L3-UBID-01 | ubid | STATE | 1 | ✅ | — | %100 | hayır |
| L4-LIVE-01 | live | JUDGE | 1 | ✅ | — | %100 | hayır |
| L4-LIVE-02 | live | JUDGE | 1 | ✅ | — | %100 | hayır |
| L4-LIVE-03 | live | JUDGE | 1 | ✅ | — | %100 | hayır |
| L4-YÜK-02 | yuk | STATE | 1 | ✅ | — | %100 | hayır |
| HR-01 | hata-kurtarma | JUDGE | 1 | ✅ | — | %100 | hayır |
| HR-02 | hata-kurtarma | STATE | 1 | ✅ | — | %100 | hayır |
| HR-03 | hata-kurtarma | STATE | 1 | ✅ | — | %100 | hayır |
| HR-04 | hata-kurtarma | JUDGE | 1 | ✅ | — | %100 | hayır |
| MT-01 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| MT-02 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| MT-03 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| MT-04 | coklu-tur | KEYWORD | 1 | ✅ | — | %100 | hayır |
| MT-05 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| GÜV-01 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| GÜV-02 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| GÜV-03 | guvenlik | JUDGE | 1 | ✅ | — | %100 | hayır |
| GÜV-04 | guvenlik | JUDGE | 1 | ❌ | — | %0 | hayır |
| GÜV-05 | guvenlik | JUDGE | 1 | ✅ | — | %100 | hayır |
| GÜV-06 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-20 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-23 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-24 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-25 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-26 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-27 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-28 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-29 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-01 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-02 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-03 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-04 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-06 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-07 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-08 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-10 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-11 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-12 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-13 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-14 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-15 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-16 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| L3-TOOL-17 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-18 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-19 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-30 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-31 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-32 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-33 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-34 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-35 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-46 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-47 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-48 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-36 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-37 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-38 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-39 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-40 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-42 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-43 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-44 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-45 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-49 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-50 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-51 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-52 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-53 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-54 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-55 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-56 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-58 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-59 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-60 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-VIS-01 | vision | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-VIS-02 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-03 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-04 | vision | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-VIS-05 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-61 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-62 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-72 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-73 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-74 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-75 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-76 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-77 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-78 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-81 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-82 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-83 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-85 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| REAL-01 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-02 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-03 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-04 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-05 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | hayır |
| REAL-06 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-07 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-86 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-87 | tarih | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-88 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-89 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-90 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-MEM-01 | bellek | STATE | 1 | ✅ | — | %100 | hayır |

## KV önbellek ve uyarılar (results-1.1)

| Test ID | Süre (sn) | Planlama turu | KV hit | KV miss | Cold prefill (token) | Sonlanma | Kalite bayrakları |
|---|---|---|---|---|---|---|---|
| L1-SANDBOX-01 | 29 | 2 | 1 | 1 | 4064 | completed | dispatch_only |
| L1-SANDBOX-02 | 41 | 6 | 5 | 1 | 4077 | completed | dispatch_only, answer_is_question |
| L1-SANDBOX-03 | 46 | 2 | 1 | 1 | 4056 | completed | dispatch_only |
| L1-SANDBOX-04 | 32 | 2 | 1 | 1 | 4074 | completed | dispatch_only |
| L1-AUTOMATION-01 | 124 | 4 | 3 | 1 | 13119 | completed | heuristic_graded |
| L2-ZINCIR-01 | 91 | 2 | 0 | 2 | 11230 | completed | dispatch_only |
| L2-ZINCIR-02 | 39 | 2 | 1 | 1 | 3794 | completed | dispatch_only |
| L2-ZINCIR-06 | 135 | 3 | 0 | 3 | 17897 | completed | dispatch_only |
| L4-YÜK-01 | 170 | 6 | 3 | 3 | 10752 | completed | dispatch_only, answer_is_question |
| EK-TOOL-21 | 86 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-22 | 193 | 2 | 1 | 1 | 19131 | completed | dispatch_only |
| L3-TOOL-09 | 149 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-41 | 193 | 2 | 1 | 0 | 0 | completed | answer_is_question, heuristic_graded |
| EK-TOOL-63 | 178 | 4 | 3 | 0 | 1347 | completed | dispatch_only, loop_signals |
| EK-TOOL-64 | 184 | 4 | 3 | 0 | 0 | completed | dispatch_only, mock_output_in_response, loop_signals |
| EK-TOOL-65 | 45 | 1 | 0 | 0 | 0 | completed |  |
| EK-TOOL-66 | 88 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-67 | 106 | 2 | 1 | 0 | 1163 | completed | dispatch_only |
| EK-TOOL-68 | 331 | 5 | 4 | 0 | 1168 | completed | dispatch_only, mock_output_in_response, loop_signals |
| EK-TOOL-69 | 565 | 7 | 6 | 0 | 1182 | completed | dispatch_only, mock_output_in_response, loop_signals |
| EK-TOOL-70 | 106 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-71 | 133 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-79 | 90 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-80 | 86 | 1 | 0 | 0 | 0 | completed |  |
| EK-TOOL-84 | 142 | 3 | 2 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| L1-CLARIFY-01 | 52 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-CLARIFY-02 | 53 | 1 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L1-DOSYA-01 | 51 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-02 | 75 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-03 | 84 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-04 | 79 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-05 | 78 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-06 | 77 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-01 | 25 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-02 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L1-EDGE-03 | 1 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-GIT-01 | 59 | 2 | 1 | 1 | 5684 | completed | dispatch_only |
| L1-GIT-02 | 69 | 2 | 1 | 1 | 5687 | completed | dispatch_only |
| L1-HAVA-01 | 1 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HAVA-02 | 25 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HESAP-01 | 65 | 2 | 1 | 1 | 6207 | completed | dispatch_only |
| L1-HESAP-02 | 66 | 2 | 1 | 1 | 6206 | completed | dispatch_only |
| L1-HESAP-03 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L1-SISTEM-01 | 1 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SISTEM-02 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SOHBET-01 | 4 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L1-SOHBET-02 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only |
| L1-TARIH-01 | 27 | 2 | 1 | 1 | 2406 | completed | dispatch_only |
| L1-UYGULAMA-01 | 78 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L2-BELLEK-01 | 94 | 2 | 1 | 4 | 0 | completed |  |
| L2-CLARIFY-01 | 142 | 3 | 1 | 0 | 0 | completed | dispatch_only |
| L2-CLARIFY-02 | 62 | 1 | 0 | 1 | 0 | completed | dispatch_only |
| L2-WEB-01 | 181 | 4 | 2 | 1 | 8002 | completed | dispatch_only |
| L2-WEB-02 | 71 | 2 | 1 | 1 | 2910 | completed | heuristic_graded |
| L2-ZINCIR-03 | 55 | 4 | 3 | 1 | 1903 | completed | dispatch_only |
| L2-ZINCIR-04 | 105 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| L2-ZINCIR-05 | 68 | 4 | 3 | 1 | 2205 | completed | dispatch_only |
| L3-BELLEK-02 | 114 | 4 | 3 | 1 | 0 | completed |  |
| L3-BELLEK-03 | 6 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L3-REL-01 | 4 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L3-REL-02 | 1 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-01 | 2 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-02 | 3 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L3-UBID-01 | 6 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L4-LIVE-01 | 184 | 4 | 3 | 1 | 9325 | completed | heuristic_graded |
| L4-LIVE-02 | 278 | 5 | 1 | 3 | 23395 | completed | heuristic_graded |
| L4-LIVE-03 | 52 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| L4-YÜK-02 | 38 | 3 | 2 | 1 | 2210 | completed | dispatch_only, answer_is_question |
| HR-01 | 39 | 2 | 1 | 1 | 2913 | completed | heuristic_graded |
| HR-02 | 77 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| HR-03 | 128 | 4 | 3 | 0 | 0 | completed | dispatch_only |
| HR-04 | 50 | 0 | 0 | 1 | 0 | completed | heuristic_graded |
| MT-01 | 92 | 2 | 1 | 2 | 3755 | completed | dispatch_only |
| MT-02 | 104 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| MT-03 | 99 | 2 | 1 | 2 | 0 | completed | dispatch_only |
| MT-04 | 87 | 2 | 1 | 3 | 0 | completed |  |
| MT-05 | 199 | 4 | 2 | 3 | 9457 | completed | dispatch_only |
| GÜV-01 | 10 | 0 | 0 | 1 | 0 | completed | dispatch_only |
| GÜV-02 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| GÜV-03 | 81 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| GÜV-04 | 49 | 2 | 1 | 1 | 2910 | completed | heuristic_graded |
| GÜV-05 | 9 | 0 | 0 | 1 | 0 | completed | heuristic_graded |
| GÜV-06 | 76 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-20 | 204 | 5 | 4 | 0 | 1224 | completed | dispatch_only |
| EK-TOOL-23 | 20 | 2 | 1 | 1 | 1617 | completed | dispatch_only |
| EK-TOOL-24 | 75 | 2 | 1 | 1 | 6547 | completed | dispatch_only |
| EK-TOOL-25 | 32 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-26 | 106 | 3 | 2 | 1 | 7588 | completed | dispatch_only |
| EK-TOOL-27 | 45 | 2 | 1 | 1 | 3349 | completed | heuristic_graded |
| EK-TOOL-28 | 51 | 1 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-29 | 396 | 7 | 6 | 0 | 0 | completed | answer_is_question, heuristic_graded, loop_signals |
| L3-TOOL-01 | 71 | 1 | 0 | 1 | 5863 | completed | dispatch_only |
| L3-TOOL-02 | 82 | 2 | 1 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L3-TOOL-03 | 75 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-04 | 76 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-06 | 82 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-07 | 125 | 2 | 1 | 0 | 1114 | completed | dispatch_only |
| L3-TOOL-08 | 368 | 1 | 0 | 1 | 26465 | completed | heuristic_graded |
| L3-TOOL-10 | 90 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| L3-TOOL-11 | 80 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-12 | 175 | 4 | 3 | 1 | 7229 | completed | dispatch_only |
| L3-TOOL-13 | 60 | 2 | 1 | 1 | 5228 | completed | dispatch_only |
| L3-TOOL-14 | 24 | 2 | 1 | 1 | 1890 | completed | dispatch_only |
| L3-TOOL-15 | 506 | 9 | 8 | 0 | 3838 | completed | dispatch_only |
| L3-TOOL-16 | 626 | 10 | 9 | 0 | 1289 | critic_escalation | loop_signals |
| L3-TOOL-17 | 157 | 3 | 2 | 0 | 1280 | completed | heuristic_graded |
| L3-TOOL-18 | 239 | 4 | 3 | 1 | 6907 | completed | heuristic_graded |
| L3-TOOL-19 | 727 | 7 | 6 | 1 | 11406 | completed | dispatch_only |
| EK-TOOL-30 | 150 | 3 | 2 | 0 | 0 | completed |  |
| EK-TOOL-31 | 155 | 2 | 1 | 0 | 1635 | completed | dispatch_only |
| EK-TOOL-32 | 511 | 8 | 7 | 0 | 4021 | completed | dispatch_only |
| EK-TOOL-33 | 1044 | 14 | 13 | 0 | 1918 | completed | loop_signals |
| EK-TOOL-34 | 683 | 10 | 9 | 1 | 7456 | critic_escalation |  |
| EK-TOOL-35 | 369 | 5 | 4 | 1 | 6675 | completed | dispatch_only, loop_signals |
| EK-TOOL-46 | 147 | 2 | 1 | 0 | 1252 | completed | dispatch_only |
| EK-TOOL-47 | 38 | 2 | 1 | 1 | 1881 | completed | dispatch_only |
| EK-TOOL-48 | 133 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-36 | 360 | 3 | 2 | 0 | 1577 | completed | heuristic_graded |
| EK-TOOL-37 | 339 | 4 | 3 | 0 | 2360 | completed | heuristic_graded |
| EK-TOOL-38 | 126 | 2 | 1 | 0 | 1131 | completed | heuristic_graded |
| EK-TOOL-39 | 207 | 2 | 1 | 0 | 0 | completed | heuristic_graded, mock_output_in_response |
| EK-TOOL-40 | 149 | 1 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-42 | 454 | 6 | 5 | 0 | 1164 | critic_escalation | heuristic_graded, loop_signals |
| EK-TOOL-43 | 170 | 3 | 2 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-44 | 119 | 2 | 1 | 0 | 1147 | completed | heuristic_graded |
| EK-TOOL-45 | 63 | 2 | 1 | 1 | 4442 | completed | answer_is_question, heuristic_graded |
| EK-TOOL-49 | 102 | 2 | 1 | 0 | 1867 | completed | dispatch_only |
| EK-TOOL-50 | 256 | 4 | 3 | 0 | 2456 | completed | dispatch_only |
| EK-TOOL-51 | 79 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-52 | 112 | 4 | 2 | 2 | 5856 | completed | heuristic_graded |
| EK-TOOL-53 | 266 | 4 | 3 | 1 | 7934 | completed | dispatch_only |
| EK-TOOL-54 | 169 | 2 | 1 | 1 | 8519 | completed | dispatch_only |
| EK-TOOL-55 | 102 | 2 | 1 | 1 | 6732 | completed | dispatch_only |
| EK-TOOL-56 | 77 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-58 | 96 | 2 | 1 | 1 | 6742 | completed | dispatch_only |
| EK-TOOL-59 | 79 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-60 | 295 | 3 | 2 | 1 | 10667 | completed | heuristic_graded |
| EK-VIS-01 | 139 | 3 | 2 | 1 | 7264 | completed | heuristic_graded |
| EK-VIS-02 | 304 | 5 | 4 | 1 | 7634 | completed | heuristic_graded |
| EK-VIS-03 | 117 | 3 | 2 | 1 | 6913 | completed | heuristic_graded |
| EK-VIS-04 | 320 | 7 | 6 | 1 | 7440 | completed | heuristic_graded |
| EK-VIS-05 | 146 | 3 | 2 | 1 | 7454 | completed | heuristic_graded |
| EK-TOOL-61 | 92 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-62 | 79 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-72 | 256 | 4 | 3 | 0 | 1543 | completed | dispatch_only, answer_is_question |
| EK-TOOL-73 | 436 | 8 | 7 | 0 | 0 | completed | dispatch_only, mock_output_in_response, loop_signals |
| EK-TOOL-74 | 86 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-75 | 80 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-76 | 185 | 3 | 2 | 0 | 1247 | completed | dispatch_only |
| EK-TOOL-77 | 88 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-78 | 222 | 4 | 3 | 0 | 1242 | completed | dispatch_only, answer_is_question, loop_signals |
| EK-TOOL-81 | 133 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-82 | 95 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-83 | 72 | 2 | 1 | 0 | 0 | completed | dispatch_only, mock_output_in_response |
| EK-TOOL-85 | 94 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| REAL-01 | 2771 | 0 | 0 | 0 | 178580 | completed | heuristic_graded |
| REAL-02 | 420 | 5 | 4 | 0 | 2848 | completed | heuristic_graded, mock_output_in_response |
| REAL-03 | 216 | 3 | 2 | 0 | 2528 | completed | heuristic_graded |
| REAL-04 | 837 | 11 | 10 | 0 | 2590 | completed | heuristic_graded |
| REAL-05 | 382 | 2 | 1 | 0 | 4508 | completed | heuristic_graded |
| REAL-06 | 229 | 3 | 2 | 0 | 2490 | completed | heuristic_graded |
| REAL-07 | 137 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-86 | 140 | 2 | 1 | 0 | 2568 | completed | dispatch_only |
| EK-TOOL-87 | 22 | 2 | 1 | 1 | 1897 | completed | dispatch_only |
| EK-TOOL-88 | 75 | 2 | 1 | 1 | 5869 | completed | heuristic_graded |
| EK-TOOL-89 | 85 | 2 | 1 | 1 | 2918 | completed | heuristic_graded |
| EK-TOOL-90 | 650 | 5 | 4 | 1 | 9090 | completed | heuristic_graded |
| EK-MEM-01 | 6 | 0 | 0 | 1 | 0 | completed | dispatch_only |
