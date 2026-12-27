# `locomo-skill-dev`

**Portable `locomo.agent` Workflow, 8 SDLC Role Playbooks & Anti-Slop Dev Mentor**  
*(Driverless Mode via `.locomo` + **WikiSkill-ready** modular capabilities for [Locomo Agent OS](https://github.com/LocomoIndonesia/locomo-agent-os) v12.5+)*

[![License](https://img.shields.io/badge/License-Apache_2.0-teal.svg)](./LICENSE)
[![Standard](https://img.shields.io/badge/Standard-agentskills.io-blue.svg)](https://agentskills.io)
[![Mode](https://img.shields.io/badge/Mode-Offline--First_%7C_Driverless-0ea5e9.svg)](#dual-mode-architecture)
[![SDLC Roles](https://img.shields.io/badge/SDLC_Roles-8_Playbooks-6366f1.svg)](#8-sdlc-role-playbooks)
[![WikiSkill Modules](https://img.shields.io/badge/WikiSkill_Modules-6_Ready-22c55e.svg)](#6-wikiskill-ready-modules)
[![Multi-Host](https://img.shields.io/badge/Hosts-WSL2_%7C_Linux_%7C_macOS_%7C_Windows-slate.svg)](#quick-install--update)

---

## Mengapa `locomo-skill-dev` Dibangun?

Tidak semua developer atau tim langsung membutuhkan stack Docker penuh **Locomo Agent OS** (`PostgreSQL` + `pgvector` + `Ollama` + `FastAPI Gateway`). **`locomo-skill-dev`** menghadirkan **versi portabel dan ringan** yang langsung berjalan di atas AI coding agent modern (**Antigravity, Codex, OpenCode, Cursor, Claude Code**) dengan fokus:

- **Anti-Slop & Anti-Context-Rot:** hanya memuat file panduan/role yang benar-benar dibutuhkan (*on-demand progressive disclosure*), membatasi baca context tanpa alasan, dan mewajibkan bukti verifikasi nyata sebelum menyatakan selesai.
- **Zero-Amnesia Continuity (`[DRIVERLESS MODE]`):** menjaga konteks proyek lewat `.locomo` + resolver 3-lapis otomatis tanpa bergantung pada server cloud.
- **Offline-First:** seluruh panduan (`docs/user-guide/`) dan referensi (`references/`) tersedia 100% lokal; koneksi ke `https://locomo.id/mcp` bersifat opsional saat online.
- **WikiSkill-Ready:** 6 modul kapabilitas terpisah siap di-ingest langsung ke `wiki_skill_embeddings` (`POST /skills/ingest`, `qwen3-embedding:0.6b` 1024-dim) begitu pengguna beralih ke `locomo.agent` Full.

---

## Dual-Mode Architecture

| Mode | Kebutuhan | Sumber Memori (3-Tier Resolution) |
|---|---|---|
| **Portable / Driverless Mode** | Nol Docker, nol server | 1. Gateway lokal `:8000` *(jika ada)* → 2. `~/.locomo.agent/docs/<code>/` → 3. Sandbox `.docs/.locomo/` |
| **Full OS Mode (`locomo.agent` v12.5+)** | `locomo-agent-os` aktif | Gateway `:8000` (`pgvector` `embedding_v2` 1024-dim) + auto-ingest 6 modul `modules/*` ke `wiki_skill_embeddings` |

> **Aturan Multi-Host (Wajib):** Jika **Windows** dan **WSL2** sama-sama tersedia di satu mesin, **WSL2 (`~/.locomo.agent`)** adalah *Single Source of Truth (SSoT)* dan **Windows (`%USERPROFILE%\.locomo.agent`)** adalah *Mirror Bridge*.

---

## 8 SDLC Role Playbooks (`roles/`)

| File Playbook | Peran |
|---|---|
| `roles/architect.md` | Perancangan arsitektur, boundary, dan keputusan teknis |
| `roles/uiux-developer.md` | Desain UI/UX, aksesibilitas, dan interaksi modern |
| `roles/coder-fixer.md` | Implementasi kode bersih, refactor, dan bugfix minimal |
| `roles/dba.md` | Desain skema database, migrasi aman, dan optimasi query |
| `roles/tester-qa.md` | Strategi pengujian, regression, dan verifikasi end-to-end |
| `roles/security-auditor.md` | Audit keamanan, Zero-Exposure secret, DLP, & hardening |
| `roles/performance-auditor.md` | Profiling, caching, memori, dan efisiensi runtime |
| `roles/reviewer-release.md` | Review akhir, kesiapan rilis, dan validasi deploy |

Lihat matriks pemilihan role & skill eksternal di [`roles/_matrix.md`](./roles/_matrix.md).

---

## 6 WikiSkill-Ready Modules (`modules/`)

- `locomo-workflow-boot-handover` — Booting, handover multi-agent, & kontinuitas lintas sesi
- `locomo-anti-slop-tdd-review` — Disiplin anti-slop, TDD, & verifikasi bukti nyata
- `locomo-deploy-shared-hosting-ftps` — Playbook deploy shared hosting / cPanel / FTPS
- `locomo-deploy-vps-docker` — Playbook deploy VPS Linux & Docker Compose
- `locomo-deploy-paas-edge` — Playbook deploy PaaS / Edge (Cloudflare, Vercel, dll.)
- `locomo-external-skill-router` — Routing terkurasi ke skill eksternal (offline-first)

---

## Quick Install & Update

> Nama folder skill menggunakan hyphen **`locomo-skill-dev`** agar patuh terhadap validator ketat `agentskills.io` (selaras dengan frontmatter `name: locomo-skill-dev`).

### Linux / macOS / WSL2 / Git Bash
```bash
git clone https://github.com/LocomoIndonesia/locomo-skill-dev.git
cd locomo-skill-dev
./install.sh            # Install baru + symlink 6 direktori global agent + inject LOCOMO:ANCHOR
./install.sh --update   # Pull terbaru (ff-only) + sync SSoT + Windows Mirror + auto-ingest :8000
./install.sh --dry-run  # Simulasi tanpa mengubah file
```

### Windows PowerShell
```powershell
git clone https://github.com/LocomoIndonesia/locomo-skill-dev.git
cd locomo-skill-dev
.\install.ps1           # Dual-Host aware: sync SSoT WSL2 + preserve mirror-bridge.json + junction/copy + LOCOMO:ANCHOR
.\install.ps1 -Update   # Update terbaru (non-fatal jika offline/dirty)
.\install.ps1 -DryRun   # Simulasi tanpa mengubah file
```

---

## On-Demand Commands

- `locomo help` / `locomo.agent help` — Menu perintah & deteksi mode aktif (`Portable` vs `Full OS`).
- `locomo docs [topic]` — Membaca **hanya** dokumen yang diminta di `docs/user-guide/` (`00-overview` s.d. `04-troubleshooting`).
- `locomo skills [query]` — Mencari indeks skill eksternal terkurasi (lokal dulu, opsional `https://locomo.id/mcp`).
- `locomo bootcheck` — Memeriksa `.locomo`, Trinity Memory, & ketersediaan Gateway `:8000`.

---

## Panduan Lokal (`docs/user-guide/`)

- [`00-overview.md`](./docs/user-guide/00-overview.md) — Gambaran umum & konsep inti
- [`01-getting-started.md`](./docs/user-guide/01-getting-started.md) — Panduan mulai cepat
- [`02-workflows-and-roles.md`](./docs/user-guide/02-workflows-and-roles.md) — Alur kerja SDLC & role playbooks
- [`03-deploy-playbook.md`](./docs/user-guide/03-deploy-playbook.md) — Ringkasan deploy lintas target
- [`04-troubleshooting.md`](./docs/user-guide/04-troubleshooting.md) — Solusi kendala umum & mode offline

---

## Lisensi

Dirilis di bawah lisensi **[Apache-2.0](./LICENSE)** — bebas digunakan, dimodifikasi, dan diintegrasikan sesuai ketentuan lisensi.  
Bagian dari ekosistem **[LocomoIndonesia](https://github.com/LocomoIndonesia)** · [`locomo.id`](https://locomo.id).
