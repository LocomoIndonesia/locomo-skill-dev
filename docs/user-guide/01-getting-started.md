# Getting Started — Onboarding & Multi-Agent Switch

## 1. Pasang Skill Global
- **Linux / macOS / WSL2:** `./install.sh`
- **Windows PowerShell:** `.\install.ps1`

Pada perangkat **Windows + WSL2**, **WSL2** ditetapkan sebagai **Single Source of Truth (SSoT)** dan **Windows** sebagai **Mirror Bridge**.

## 2. Inisialisasi Proyek Baru (Driverless Mode)
1. Salin `assets/.locomo.template.json` ke `.locomo` di root proyek, lalu isi `project_code` & `project_name`.
2. Salin `assets/AGENTS.v12.5.portable.md` ke `AGENTS.md` (jaga agar tetap ringkas < 60 baris).
3. Buat folder `~/.locomo.agent/docs/{project_code}/` (atau `.docs/.locomo/` jika sandbox ketat) dan salin:
   - `assets/id.template.json` → `id.json`
   - `assets/cortex.template.json` → `cortex.json`
   - `assets/changelog.template.md` → `changelog.md`
   - `error-traces.log` kosong

## 3. Berpindah Antar AI Agent Tanpa Drift
Saat berpindah dari Cursor → Claude Code → Antigravity → Codex/OpenCode:
- Agent lama wajib memperbarui `cortex.json` (`current_phase`, `active_tasks`, `last_agent`) dan menambah 1 ringkasan di `changelog.md`.
- Agent baru wajib menjalankan `locomo bootcheck` (membaca `.locomo` → `cortex.json` → `changelog.md`) sebelum mengedit kode.
