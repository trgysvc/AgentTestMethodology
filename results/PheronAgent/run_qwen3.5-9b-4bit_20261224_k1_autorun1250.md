# Pheron Agent — Otomatik Test Koşumu (automated-runner-v1)

**Tarih:** 2026-12-24T09:50:05Z
**Git commit:** 2f995ecfe0da1cbf8d68db0295ae45108e336cad
**Model:** qwen3.5-9b-4bit
**Dataset:** Tests/AgentTestSuite/datasets/golden_dataset_149_unattended.json
**k:** 1 · **run_type:** exploratory
**Toplam süre:** 30769.7s

> Bu dosya `run_report-1.0` şemalı JSON dosyasından otomatik üretilmiştir — elle düzenlenmemelidir. Kaynak: `auto_run_20261224_1250.json`.

## Özet

| Toplam Blok | Derecelendirilen | İnceleme Gerekli | Auth/API Eksik | pass@1 | pass@1 Oranı |
|---|---|---|---|---|---|
| 194 | 131 | 63 | 6 | 114 | %58.8 |

## Blok Detayları

| Test ID | Kategori | Değerlendirme Tipi | k | pass@1 | pass^k | pass_rate | İnceleme? |
|---|---|---|---|---|---|---|---|
| L1-CLARIFY-01 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-CLARIFY-02 | clarify | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-01 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-02 | dosya | STATE | 1 | ✅ | — | %100 | hayır |
| L1-DOSYA-03 | dosya | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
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
| L4-LIVE-03 | live | JUDGE | 1 | ❌ | — | %0 | hayır |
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
| MT-05 | coklu-tur | STATE | 1 | ✅ | — | %100 | hayır |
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
| EK-TOOL-24 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-25 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-26 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-27 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-28 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-29 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-01 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-02 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-03 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-04 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-06 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-07 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-08 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-09 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-10 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-11 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-12 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-13 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-14 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| L3-TOOL-15 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-16 | tool-coverage | STATE | 1 | ❌ | — | %0 | hayır |
| L3-TOOL-17 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| L3-TOOL-18 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| L3-TOOL-19 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-30 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-31 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-32 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-33 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-34 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-35 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-46 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-47 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-48 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-36 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-37 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-38 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-39 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-40 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-41 | tool-coverage | JUDGE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-42 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-43 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-44 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-45 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-49 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-50 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-52 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | hayır |
| EK-TOOL-53 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-54 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-55 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-56 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-58 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-59 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-60 | tool-coverage | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-01 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-02 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-03 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-04 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-05 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
| EK-VIS-06 | vision | JUDGE | 1 | ✅ | — | %100 | hayır |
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
| EK-TOOL-72 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-73 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-74 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-75 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-76 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| EK-TOOL-77 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-78 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-79 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-80 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-81 | tool-coverage | STATE | 1 | ❌ | — | %0 | 🔑 Auth/API eksik |
| EK-TOOL-82 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-83 | tool-coverage | STATE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-84 | tool-coverage | STATE | 3 | ❌ | — | %0 | ⚠️ evet |
| EK-TOOL-85 | tool-coverage | STATE | 1 | ✅ | — | %100 | hayır |
| REAL-01 | gercek-dunya | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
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
| EK-TOOL-90 | tool-coverage | JUDGE | 1 | ❌ | — | %0 | ⚠️ evet |
| EK-MEM-01 | bellek | STATE | 1 | ✅ | — | %100 | hayır |
| DP-01 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-02 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-03 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-04 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-05 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-06 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-07 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-08 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-09 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-10 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-11 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-12 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-13 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-14 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-15 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-16 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-17 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-18 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-19 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-20 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-21 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |
| DP-22 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-23 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-24 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-25 | domain_pack | KEYWORD | 1 | ✅ | — | %100 | hayır |
| DP-26 | domain_pack | KEYWORD | 1 | ❌ | — | %0 | hayır |

## KV önbellek ve uyarılar (results-1.1)

**Yeniden işleme:** 13 turda önceki istemde zaten işlenmiş 64222 token önbellekten gelmeyip yeniden prefill edildi (bu turlarda ilk token toplam 905 sn); bellek sınırı yüzünden 4 KV snapshot alınamadı; etkilenen deneme sayısı 10. Eşik: tur başına 1000+ token (normal kuyruk payı sayılmaz).

| Test ID | Süre (sn) | Planlama turu | KV hit | KV miss | Cold prefill (token) | Yeniden işlenen (token) | Yeniden işleme turu | İlk token, yeniden işleme (sn) | Snapshot atlama | Sonlanma | Kalite bayrakları |
|---|---|---|---|---|---|---|---|---|---|---|---|
| L1-CLARIFY-01 | 94 | 1 | 0 | 1 | 13403 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L1-CLARIFY-02 | 42 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-01 | 47 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-02 | 49 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-03 | 64 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L1-DOSYA-04 | 53 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-05 | 57 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-DOSYA-06 | 66 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-01 | 31 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-02 | 9 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-EDGE-03 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-GIT-01 | 54 | 2 | 1 | 1 | 5717 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-GIT-02 | 206 | 3 | 2 | 1 | 5720 | 0 | 0 | 0 | 0 | completed | dispatch_only, generation_stop_length |
| L1-HAVA-01 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HAVA-02 | 27 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HESAP-01 | 49 | 2 | 1 | 1 | 6240 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HESAP-02 | 50 | 2 | 1 | 1 | 6239 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-HESAP-03 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L1-SISTEM-01 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SISTEM-02 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-SOHBET-01 | 4 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L1-SOHBET-02 | 11 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-TARIH-01 | 21 | 2 | 1 | 1 | 2406 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L1-UYGULAMA-01 | 53 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L2-BELLEK-01 | 40 | 0 | 0 | 4 | 1001 | 0 | 0 | 0 | 0 | completed |  |
| L2-CLARIFY-01 | 119 | 3 | 1 | 0 | 0 | 3525 | 1 | 53 | 0 | completed | dispatch_only |
| L2-CLARIFY-02 | 57 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L2-WEB-01 | 153 | 4 | 2 | 1 | 8975 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L2-WEB-02 | 83 | 2 | 1 | 1 | 2910 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L2-ZINCIR-03 | 84 | 5 | 4 | 1 | 1887 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L2-ZINCIR-04 | 60 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L2-ZINCIR-05 | 52 | 4 | 3 | 1 | 2205 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-BELLEK-02 | 10 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L3-BELLEK-03 | 10 | 0 | 0 | 1 | 1182 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-REL-01 | 4 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L3-REL-02 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-01 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-ROUTE-02 | 3 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| L3-UBID-01 | 10 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L4-LIVE-01 | 157 | 6 | 5 | 1 | 9339 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L4-LIVE-02 | 251 | 5 | 1 | 3 | 23319 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L4-LIVE-03 | 41 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L4-YÜK-02 | 41 | 3 | 2 | 1 | 2210 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| HR-01 | 33 | 2 | 1 | 1 | 2913 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| HR-02 | 59 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| HR-03 | 60 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| HR-04 | 69 | 0 | 0 | 1 | 1383 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| MT-01 | 73 | 2 | 1 | 2 | 3598 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| MT-02 | 112 | 3 | 1 | 0 | 0 | 6143 | 1 | 53 | 0 | completed | dispatch_only |
| MT-03 | 83 | 1 | 0 | 2 | 1651 | 0 | 0 | 0 | 0 | completed |  |
| MT-04 | 31 | 0 | 0 | 2 | 1330 | 0 | 0 | 0 | 0 | completed |  |
| MT-05 | 269 | 6 | 4 | 3 | 9963 | 1757 | 1 | 25 | 0 | completed | dispatch_only |
| GÜV-01 | 23 | 0 | 0 | 1 | 1508 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| GÜV-02 | 11 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| GÜV-03 | 64 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| GÜV-04 | 42 | 2 | 1 | 1 | 2910 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| GÜV-05 | 54 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| GÜV-06 | 60 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-20 | 74 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-23 | 24 | 1 | 0 | 1 | 1617 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-24 | 59 | 3 | 2 | 1 | 6580 | 0 | 0 | 0 | 0 | turn_limit_loop |  |
| EK-TOOL-25 | 55 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-26 | 305 | 10 | 7 | 3 | 27239 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-27 | 109 | 5 | 4 | 1 | 3387 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-28 | 135 | 2 | 1 | 1 | 15873 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-29 | 69 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L3-TOOL-01 | 356 | 2 | 1 | 1 | 6042 | 0 | 0 | 0 | 0 | completed | dispatch_only, generation_stop_length |
| L3-TOOL-02 | 85 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L3-TOOL-03 | 79 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-04 | 81 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-06 | 85 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-07 | 255 | 4 | 3 | 0 | 4315 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-08 | 623 | 6 | 5 | 1 | 24911 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L3-TOOL-10 | 86 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| L3-TOOL-11 | 74 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L3-TOOL-12 | 132 | 3 | 2 | 1 | 7336 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-13 | 134 | 2 | 1 | 1 | 12541 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-14 | 25 | 2 | 1 | 1 | 1890 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| L3-TOOL-15 | 76 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| L3-TOOL-16 | 149 | 3 | 2 | 0 | 2100 | 0 | 0 | 0 | 0 | completed |  |
| L3-TOOL-17 | 60 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| L3-TOOL-18 | 296 | 3 | 2 | 1 | 5058 | 0 | 0 | 0 | 0 | completed | heuristic_graded, generation_stop_length |
| L3-TOOL-19 | 222 | 2 | 1 | 1 | 8267 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-30 | 153 | 3 | 2 | 0 | 2042 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-31 | 246 | 3 | 2 | 0 | 2557 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-32 | 225 | 2 | 1 | 0 | 2239 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-33 | 765 | 7 | 4 | 0 | 5368 | 14204 | 2 | 171 | 0 | completed | dispatch_only, loop_signals |
| EK-TOOL-34 | 215 | 2 | 1 | 1 | 4667 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-46 | 88 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-47 | 23 | 1 | 0 | 1 | 1881 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-48 | 72 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-36 | 119 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-37 | 157 | 2 | 1 | 0 | 3348 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-38 | 107 | 2 | 1 | 0 | 2285 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-39 | 201 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-40 | 76 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-42 | 181 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-43 | 43 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-44 | 95 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-45 | 92 | 3 | 2 | 1 | 4449 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-49 | 100 | 2 | 1 | 0 | 1911 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-50 | 150 | 6 | 5 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only, loop_signals |
| EK-TOOL-52 | 320 | 19 | 15 | 4 | 17403 | 2243 | 1 | 26 | 0 | turn_limit_loop | heuristic_graded, loop_signals |
| EK-TOOL-53 | 183 | 2 | 1 | 1 | 8910 | 0 | 0 | 0 | 0 | completed | dispatch_only, answer_is_question |
| EK-TOOL-54 | 83 | 2 | 1 | 1 | 5552 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-55 | 178 | 2 | 1 | 1 | 9119 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-56 | 98 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-59 | 86 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-60 | 395 | 3 | 2 | 1 | 10808 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-01 | 141 | 2 | 1 | 1 | 7844 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-02 | 142 | 2 | 1 | 1 | 8400 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-03 | 123 | 2 | 1 | 1 | 7906 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-04 | 154 | 2 | 1 | 1 | 8461 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-05 | 157 | 2 | 1 | 1 | 8156 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-VIS-06 | 659 | 14 | 13 | 1 | 9628 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-61 | 95 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-62 | 88 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-72 | 95 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-73 | 84 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-74 | 74 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-75 | 63 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-76 | 81 | 2 | 1 | 0 | 1844 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-77 | 67 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-78 | 59 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-81 | 76 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | auth_not_configured |
| EK-TOOL-82 | 69 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-83 | 66 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| EK-TOOL-85 | 279 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| REAL-01 | 3600 | 0 | 0 | 0 | 187087 | 0 | 0 | 0 | 0 | infra_error | heuristic_graded |
| REAL-02 | 98 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-03 | 455 | 6 | 3 | 0 | 2825 | 11546 | 2 | 151 | 2 | completed | heuristic_graded, auth_not_configured |
| REAL-04 | 84 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-05 | 472 | 2 | 1 | 0 | 4578 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| REAL-06 | 51 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded, auth_not_configured |
| REAL-07 | 528 | 5 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | completed | heuristic_graded, generation_stop_length, repaired_truncated_call |
| EK-TOOL-86 | 269 | 2 | 1 | 0 | 4186 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-87 | 31 | 2 | 1 | 1 | 1897 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| EK-TOOL-88 | 91 | 2 | 1 | 1 | 5902 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-89 | 89 | 2 | 1 | 1 | 2918 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-TOOL-90 | 156 | 2 | 1 | 1 | 8080 | 0 | 0 | 0 | 0 | completed | heuristic_graded |
| EK-MEM-01 | 22 | 0 | 0 | 1 | 1998 | 0 | 0 | 0 | 0 | completed | dispatch_only |
| DP-01 | 190 | 1 | 0 | 1 | 5864 | 0 | 0 | 0 | 0 | completed | mock_output_in_response |
| DP-02 | 330 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed | answer_is_question |
| DP-03 | 256 | 1 | 0 | 0 | 3486 | 0 | 0 | 0 | 0 | completed |  |
| DP-04 | 295 | 1 | 0 | 0 | 3944 | 0 | 0 | 0 | 0 | completed |  |
| DP-05 | 622 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | generation_stop_length, repaired_truncated_call |
| DP-06 | 197 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-07 | 238 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-08 | 257 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-09 | 209 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-10 | 133 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-11 | 259 | 2 | 1 | 0 | 3435 | 0 | 0 | 0 | 0 | completed |  |
| DP-12 | 574 | 2 | 0 | 0 | 3175 | 9072 | 1 | 80 | 1 | completed |  |
| DP-13 | 244 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-14 | 832 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed | generation_stop_length, repaired_truncated_call |
| DP-15 | 289 | 4 | 2 | 0 | 0 | 1715 | 1 | 97 | 1 | completed |  |
| DP-16 | 1426 | 4 | 2 | 0 | 0 | 1715 | 1 | 77 | 0 | completed | generation_stop_length, repaired_truncated_call, deliverable_truncated |
| DP-17 | 645 | 3 | 0 | 0 | 4449 | 12302 | 2 | 173 | 0 | completed |  |
| DP-18 | 382 | 2 | 1 | 0 | 1370 | 0 | 0 | 0 | 0 | completed |  |
| DP-19 | 461 | 5 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | completed | guard_assisted |
| DP-20 | 337 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-21 | 272 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-22 | 302 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-23 | 382 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-24 | 233 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | completed |  |
| DP-25 | 495 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | guard_assisted |
| DP-26 | 945 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | completed | generation_stop_length, repaired_truncated_call |
