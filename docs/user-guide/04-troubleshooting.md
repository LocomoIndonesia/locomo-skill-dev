# Troubleshooting

## 1. Agent Tidak Bisa Membaca `~/.locomo.agent/` (Sandbox Lock)
- Gunakan **Tier 1** (Gateway `http://127.0.0.1:8000/memory/cortex?project_code=...`) bila Full OS aktif.
- Jika `[DRIVERLESS MODE]`, gunakan fallback workspace-local `.docs/.locomo/` lalu sinkronkan dari terminal host.

## 2. Split-Brain Antara Windows & WSL2
- Aturan resmi: **WSL2 `~/.locomo.agent/` adalah SSoT**, Windows `%USERPROFILE%\.locomo.agent\` adalah **Mirror Bridge**.
- Jangan menulis `cortex.json`/`changelog.md` ke `C:\Users\<user>\.locomo.agent\docs\`. Jalankan `.\install.ps1` atau `./install.sh --update` untuk menyinkronkan mirror.

## 3. Gateway `:8000` Offline
- Tidak masalah: `locomo-skill-dev` otomatis bekerja di **`[DRIVERLESS MODE]`**.
- Untuk mengaktifkan kembali memori vektor & WikiSkill, jalankan `docker compose -p locomo-agent-gateway up -d` dari `~/.locomo.agent/drivers`.

## 4. `locomo.id/mcp` Tidak Dapat Diakses / Offline
- `https://locomo.id/mcp` bersifat opsional/online-only. Gunakan `docs/user-guide/` dan `references/` lokal (Tier 1) — seluruh alur kerja tetap berjalan normal offline.
