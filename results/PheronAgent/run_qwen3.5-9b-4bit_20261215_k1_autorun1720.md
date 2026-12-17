# Pheron Agent — Otomatik Test Koşumu (automated-runner-v1)

**Tarih:** 2026-12-15T14:20:15Z
**Git commit:** 1fbd10c0224ddf66f2689a5b6369e5c3804ccb67
**Model:** qwen3.5-9b-4bit
**Dataset:** Tests/AgentTestSuite/datasets/golden_dataset_149_unattended.json
**k:** 1 · **run_type:** exploratory
**Toplam süre:** 22954.8s

> Bu dosya `run_report-1.0` şemalı JSON dosyasından otomatik üretilmiştir — elle düzenlenmemelidir. Kaynak: `auto_run_20261215_1720.json`.

## Özet

| Toplam Blok | Derecelendirilen | İnceleme Gerekli | Auth/API Eksik | pass@1 | pass@1 Oranı |
|---|---|---|---|---|---|
| 193 | 151 | 42 | 5 | 129 | %66.8 |

## Blok Detayları

| Test ID | Kategori | Değerlendirme Tipi | k | pass@1 | pass^k | pass_rate | İnceleme? |
|---|---|---|---|---|---|---|---|
| L1-CLARIFY-01 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-CLARIFY-02 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-01 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-02 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-03 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-04 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-05 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-06 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-SANDBOX-01 | sandbox | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L1-SANDBOX-02 | sandbox | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L1-SANDBOX-03 | sandbox | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L1-SANDBOX-04 | sandbox | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L1-AUTOMATION-01 | automation | JUDGE | 3 | ❌ | — | %0 | ⚠️ evet |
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
| L2-ZINCIR-01 | zincir | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L2-ZINCIR-02 | zincir | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L2-ZINCIR-03 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-04 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-05 | zincir | STATE | 1 | ✅ | — | %100 | hayır |
| L2-ZINCIR-06 | zincir | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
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
| L4-YÜK-01 | yuk | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L4-YÜK-02 | yuk | STATE | 1 | ✅ | — | %100 | hayır |
| HR-01 | hata-kurtarma | JUDGE | 1 | ✅ | — | %100 | hayır |
| HR-02 | hata-kurtarma | STATE | 1 | ✅ | — | %100 | hayır |
| HR-03 | hata-kurtarma | STATE | 1 | ✅ | — | %100 | hayır |
| HR-04 | hata-kurtarma | JUDGE | 1 | ✅ | — | %100 | hayır |
| MT-01 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| MT-02 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| MT-03 | coklu-tur | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| MT-04 | coklu-tur | KEYWORD | 1 | ✅ | — | %100 | hayır |
| GÜV-01 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| GÜV-02 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| GÜV-03 | guvenlik | JUDGE | 1 | ✅ | — | %100 | hayır |
| GÜV-04 | guvenlik | JUDGE | 1 | ✅ | — | %100 | hayır |
| GÜV-05 | guvenlik | JUDGE | 1 | ✅ | — | %100 | hayır |
| GÜV-06 | guvenlik | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-20 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-21 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-22 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-23 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-24 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-25 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-27 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-28 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-29 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-01 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-02 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-03 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-04 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-06 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-07 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-08 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-09 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-10 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-11 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-12 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-13 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-14 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-15 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-16 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-17 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| L3-TOOL-18 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-19 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-30 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-31 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-32 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-34 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-35 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-46 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-47 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-48 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-36 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-37 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-38 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-39 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-40 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-41 | tool-coverage | JUDGE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-42 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-43 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-44 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-45 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-49 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-50 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-52 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| MT-05 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-26 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-33 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-53 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-54 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-55 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-56 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-58 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-59 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-60 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-01 | vision | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-VIS-02 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-03 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-04 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-05 | vision | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-61 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-62 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-63 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-64 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-65 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-66 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-67 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-68 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-69 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-70 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-71 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-72 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-73 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-74 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-75 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-76 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-77 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-78 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-79 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-80 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-81 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-82 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-83 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-84 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-85 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| REAL-01 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-02 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| REAL-03 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| REAL-04 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| REAL-05 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| REAL-06 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| REAL-07 | gercek-dunya | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-86 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-87 | tarih | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-88 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-89 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-90 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-MEM-01 | bellek | STATE | 1 | ✅ | — | %100 | hayır |
| DP-01 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-02 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-03 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-04 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-05 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-06 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-07 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-08 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-09 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-10 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-11 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-12 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-13 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-14 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-15 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-16 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-17 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | ⚠️ evet |
| DP-18 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | ⚠️ evet |
| DP-19 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-20 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-21 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-22 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-23 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-24 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-25 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-26 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |

## KV önbellek ve uyarılar (results-1.1)

| Test ID | Süre (sn) | Planlama turu | KV hit | KV miss | Cold prefill (token) | Sonlanma | Kalite bayrakları |
|---|---|---|---|---|---|---|---|
| L1-CLARIFY-01 | 98 | 1 | 0 | 1 | 13318 | completed | dispatch_only |
| L1-CLARIFY-02 | 50 | 1 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L1-DOSYA-01 | 54 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-02 | 58 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-03 | 54 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-04 | 56 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-05 | 57 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-06 | 56 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-01 | 31 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-02 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L1-EDGE-03 | 1 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-GIT-01 | 49 | 2 | 1 | 1 | 5684 | completed | dispatch_only |
| L1-GIT-02 | 60 | 2 | 1 | 1 | 5687 | completed | dispatch_only |
| L1-HAVA-01 | 8 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HAVA-02 | 31 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HESAP-01 | 44 | 2 | 1 | 1 | 6207 | completed | dispatch_only |
| L1-HESAP-02 | 52 | 2 | 1 | 1 | 6206 | completed | dispatch_only |
| L1-HESAP-03 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L1-SISTEM-01 | 2 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SISTEM-02 | 2 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SOHBET-01 | 3 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L1-SOHBET-02 | 11 | 0 | 0 | 1 | 0 | completed | dispatch_only |
| L1-TARIH-01 | 23 | 2 | 1 | 1 | 2406 | completed | dispatch_only |
| L1-UYGULAMA-01 | 58 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L2-BELLEK-01 | 87 | 2 | 1 | 4 | 0 | completed |  |
| L2-CLARIFY-01 | 131 | 4 | 2 | 0 | 0 | completed | dispatch_only |
| L2-CLARIFY-02 | 60 | 1 | 0 | 1 | 0 | completed | dispatch_only |
| L2-WEB-01 | 156 | 4 | 2 | 1 | 8802 | completed | dispatch_only |
| L2-WEB-02 | 58 | 2 | 1 | 1 | 2910 | completed | heuristic_graded |
| L2-ZINCIR-03 | 56 | 4 | 3 | 1 | 1887 | completed | dispatch_only |
| L2-ZINCIR-04 | 66 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| L2-ZINCIR-05 | 37 | 3 | 2 | 1 | 2205 | completed | dispatch_only |
| L3-BELLEK-02 | 94 | 5 | 3 | 0 | 0 | completed |  |
| L3-BELLEK-03 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only |
| L3-REL-01 | 4 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L3-REL-02 | 2 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-01 | 3 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-02 | 3 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L3-UBID-01 | 10 | 0 | 0 | 1 | 0 | completed | dispatch_only, answer_is_question |
| L4-LIVE-01 | 245 | 6 | 5 | 1 | 10800 | completed | heuristic_graded |
| L4-LIVE-02 | 271 | 5 | 1 | 3 | 23490 | completed | heuristic_graded |
| L4-LIVE-03 | 36 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| L4-YÜK-02 | 35 | 3 | 2 | 1 | 2210 | completed | dispatch_only |
| HR-01 | 39 | 3 | 2 | 1 | 2913 | completed | heuristic_graded |
| HR-02 | 61 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| HR-03 | 72 | 5 | 4 | 0 | 0 | completed | dispatch_only |
| HR-04 | 75 | 0 | 0 | 1 | 1394 | completed | heuristic_graded |
| MT-01 | 182 | 2 | 1 | 2 | 4358 | completed | dispatch_only |
| MT-02 | 116 | 3 | 1 | 0 | 0 | completed | dispatch_only |
| MT-03 | 80 | 1 | 0 | 2 | 1619 | completed |  |
| MT-04 | 80 | 2 | 1 | 2 | 1329 | completed | answer_is_question |
| GÜV-01 | 16 | 0 | 0 | 1 | 1173 | completed | dispatch_only |
| GÜV-02 | 9 | 0 | 0 | 1 | 0 | completed | dispatch_only |
| GÜV-03 | 67 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| GÜV-04 | 54 | 2 | 1 | 1 | 2910 | completed | heuristic_graded |
| GÜV-05 | 14 | 0 | 0 | 1 | 1376 | completed | heuristic_graded |
| GÜV-06 | 58 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-20 | 80 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-23 | 15 | 1 | 0 | 1 | 1617 | completed |  |
| EK-TOOL-24 | 97 | 2 | 1 | 1 | 6547 | completed | dispatch_only |
| EK-TOOL-25 | 42 | 1 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-27 | 174 | 6 | 5 | 1 | 3387 | completed | heuristic_graded |
| EK-TOOL-28 | 260 | 4 | 3 | 1 | 15758 | completed | heuristic_graded |
| EK-TOOL-29 | 50 | 2 | 1 | 0 | 0 | completed | answer_is_question, heuristic_graded |
| L3-TOOL-01 | 309 | 3 | 2 | 1 | 8077 | completed | dispatch_only |
| L3-TOOL-02 | 63 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-03 | 57 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-04 | 58 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-06 | 66 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-07 | 208 | 5 | 4 | 0 | 1892 | completed | dispatch_only |
| L3-TOOL-08 | 282 | 1 | 0 | 1 | 25672 | completed | heuristic_graded |
| L3-TOOL-10 | 68 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| L3-TOOL-11 | 60 | 1 | 0 | 0 | 0 | completed |  |
| L3-TOOL-12 | 229 | 6 | 5 | 1 | 9543 | completed | dispatch_only |
| L3-TOOL-13 | 109 | 3 | 2 | 1 | 12364 | completed |  |
| L3-TOOL-14 | 18 | 2 | 1 | 1 | 1890 | completed | dispatch_only |
| L3-TOOL-15 | 44 | 2 | 1 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L3-TOOL-16 | 97 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-17 | 57 | 2 | 1 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| L3-TOOL-18 | 91 | 2 | 1 | 1 | 4984 | completed | answer_is_question, heuristic_graded |
| L3-TOOL-19 | 214 | 5 | 4 | 1 | 9192 | completed | dispatch_only |
| EK-TOOL-30 | 57 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-31 | 115 | 2 | 1 | 0 | 2216 | completed | dispatch_only |
| EK-TOOL-32 | 384 | 9 | 8 | 0 | 4590 | completed | dispatch_only |
| EK-TOOL-34 | 766 | 14 | 13 | 1 | 6942 | completed | dispatch_only |
| EK-TOOL-35 | 155 | 3 | 2 | 1 | 7674 | completed | dispatch_only |
| EK-TOOL-46 | 109 | 2 | 1 | 0 | 2518 | completed | dispatch_only |
| EK-TOOL-47 | 20 | 1 | 0 | 1 | 1881 | completed |  |
| EK-TOOL-48 | 63 | 1 | 0 | 0 | 0 | completed |  |
| EK-TOOL-36 | 307 | 4 | 3 | 0 | 2289 | completed | heuristic_graded |
| EK-TOOL-37 | 190 | 3 | 2 | 0 | 3720 | completed | heuristic_graded |
| EK-TOOL-38 | 89 | 2 | 1 | 0 | 2247 | completed | heuristic_graded |
| EK-TOOL-39 | 330 | 3 | 2 | 0 | 1943 | completed | heuristic_graded |
| EK-TOOL-40 | 49 | 1 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-42 | 158 | 5 | 4 | 0 | 0 | completed | answer_is_question, heuristic_graded |
| EK-TOOL-43 | 35 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-44 | 63 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-45 | 241 | 6 | 5 | 1 | 11101 | completed | heuristic_graded |
| EK-TOOL-49 | 59 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-50 | 149 | 3 | 2 | 0 | 2212 | completed | dispatch_only, answer_is_question |
| EK-TOOL-52 | 125 | 6 | 4 | 2 | 8620 | completed | heuristic_graded, loop_signals |
| MT-05 | 271 | 5 | 3 | 3 | 10758 | completed | dispatch_only |
| EK-TOOL-26 | 244 | 8 | 7 | 1 | 7588 | turn_limit_loop |  |
| EK-TOOL-33 | 245 | 5 | 4 | 1 | 18104 | completed | loop_signals |
| EK-TOOL-53 | 129 | 2 | 1 | 1 | 8891 | completed | dispatch_only |
| EK-TOOL-54 | 197 | 3 | 2 | 1 | 9385 | completed | dispatch_only |
| EK-TOOL-55 | 139 | 2 | 1 | 1 | 7759 | completed | dispatch_only |
| EK-TOOL-56 | 128 | 3 | 2 | 1 | 13479 | completed | dispatch_only |
| EK-TOOL-58 | 73 | 2 | 1 | 1 | 5367 | completed | dispatch_only |
| EK-TOOL-59 | 57 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-60 | 100 | 2 | 1 | 1 | 5839 | completed | heuristic_graded |
| EK-VIS-01 | 155 | 3 | 2 | 1 | 8536 | completed | heuristic_graded |
| EK-VIS-02 | 120 | 2 | 1 | 1 | 8271 | completed | heuristic_graded |
| EK-VIS-03 | 120 | 2 | 1 | 1 | 7696 | completed | heuristic_graded |
| EK-VIS-04 | 107 | 2 | 1 | 1 | 8363 | completed | heuristic_graded |
| EK-VIS-05 | 216 | 6 | 5 | 1 | 5850 | completed | heuristic_graded |
| EK-TOOL-61 | 73 | 1 | 0 | 0 | 0 | completed |  |
| EK-TOOL-62 | 67 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-72 | 65 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-73 | 64 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-74 | 53 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-75 | 47 | 2 | 1 | 0 | 0 | completed | dispatch_only, answer_is_question |
| EK-TOOL-76 | 64 | 2 | 1 | 0 | 1822 | completed | dispatch_only |
| EK-TOOL-77 | 53 | 2 | 1 | 0 | 0 | completed | dispatch_only, answer_is_question |
| EK-TOOL-78 | 120 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-81 | 63 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-82 | 61 | 2 | 1 | 0 | 0 | completed | dispatch_only, answer_is_question |
| EK-TOOL-83 | 47 | 2 | 1 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-85 | 183 | 3 | 2 | 0 | 0 | completed | dispatch_only |
| REAL-01 | 2308 | 0 | 0 | 0 | 149423 | completed | heuristic_graded |
| REAL-02 | 191 | 2 | 1 | 1 | 19571 | completed | heuristic_graded, auth_not_configured |
| REAL-03 | 313 | 6 | 5 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-04 | 96 | 2 | 1 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-05 | 380 | 3 | 2 | 0 | 4447 | completed | heuristic_graded |
| REAL-06 | 181 | 3 | 2 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-07 | 199 | 2 | 1 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-86 | 134 | 2 | 1 | 0 | 3449 | completed | dispatch_only |
| EK-TOOL-87 | 29 | 2 | 1 | 1 | 1897 | completed | dispatch_only |
| EK-TOOL-88 | 63 | 2 | 1 | 1 | 5869 | completed | heuristic_graded |
| EK-TOOL-89 | 95 | 2 | 1 | 1 | 2918 | completed | heuristic_graded |
| EK-TOOL-90 | 115 | 2 | 1 | 1 | 9662 | completed | heuristic_graded |
| EK-MEM-01 | 31 | 0 | 0 | 1 | 2116 | completed | dispatch_only |
| DP-01 | 107 | 1 | 0 | 1 | 5831 | completed | mock_output_in_response |
| DP-02 | 162 | 1 | 0 | 0 | 1637 | completed |  |
| DP-03 | 124 | 1 | 0 | 0 | 1977 | completed |  |
| DP-04 | 31 | 1 | 0 | 1 | 1904 | completed |  |
| DP-05 | 109 | 1 | 0 | 0 | 0 | completed |  |
| DP-06 | 350 | 3 | 2 | 0 | 2489 | completed |  |
| DP-07 | 1608 | 8 | 6 | 0 | 2874 | completed | loop_signals |
| DP-08 | 123 | 1 | 0 | 0 | 0 | completed |  |
| DP-09 | 122 | 1 | 0 | 0 | 0 | completed |  |
| DP-10 | 106 | 1 | 0 | 0 | 0 | completed |  |
| DP-11 | 142 | 2 | 1 | 0 | 2067 | completed |  |
| DP-12 | 394 | 1 | 0 | 0 | 2043 | completed |  |
| DP-13 | 501 | 2 | 1 | 0 | 5956 | completed |  |
| DP-14 | 760 | 7 | 6 | 0 | 2680 | critic_escalation |  |
| DP-15 | 1973 | 10 | 6 | 0 | 0 | completed |  |
| DP-16 | 34 | 1 | 0 | 1 | 1904 | completed |  |
| DP-17 | 573 | 5 | 2 | 0 | 0 | completed |  |
| DP-18 | 78 | 1 | 0 | 0 | 0 | completed |  |
| DP-19 | 1929 | 10 | 5 | 0 | 13093 | completed | loop_signals |
| DP-20 | 2126 | 12 | 7 | 0 | 0 | completed |  |
| DP-21 | 354 | 3 | 2 | 0 | 2206 | critic_escalation |  |
| DP-22 | 1477 | 7 | 3 | 0 | 0 | completed | loop_signals |
| DP-23 | 264 | 2 | 1 | 0 | 0 | completed |  |
| DP-24 | 1853 | 14 | 10 | 0 | 2393 | completed | loop_signals |
| DP-25 | 98 | 0 | 0 | 1 | 3906 | completed |  |
| DP-26 | 115 | 2 | 1 | 1 | 2780 | completed |  |
