# Workflows & Task-Value Gating

## Task-Value Gating (Pilih Lajur Sebelum Coding)
1. **`VIBE` (Trivial):** Edit kecil 1 file, tanya-jawab, tidak menyentuh DB/auth/deploy → eksekusi langsung.
2. **`FACTORY` (Standar):** Fitur/bug multi-file atau integrasi API → 4 Makro-Fase (`THINK → SYNC → ACT → REFLECT`).
3. **`ARCHITECTURAL` (Kritis):** Skema DB besar, auth/security, migrasi core, atau deploy produksi → 4 Makro-Fase + wajib `FPLAN-*.md` + `[START_APPROVAL]`.

## 4 Makro-Fase
- **THINK:** Klarifikasi ambiguitas (maks 3–5 pertanyaan), sebutkan >=3 edge case, tulis `FPLAN-*.md` di `~/.locomo.agent/docs/{code}/fplans/` atau `.docs/fplans/`.
- **SYNC:** Kunci kontrak DB, API, dan UI sebelum menulis logika.
- **ACT:** Perubahan atomik kecil, TDD untuk logika inti/bug, *Tiered Execution* (Docker → WSL2 → Host), audit anti-slop.
- **REFLECT:** Jalankan verifikasi setelah edit terakhir, lalu update `cortex.json`, `changelog.md`, dan `error-traces.log`.

## Circuit Breaker
Jika perbaikan gagal **3 kali berturut-turut**, hentikan loop, tandai status `BLOCKED`/`DEGRADED` di `cortex.json`, catat akar masalah ke `error-traces.log`, dan minta keputusan manusia (`[ESCALATION_GATE]`).
