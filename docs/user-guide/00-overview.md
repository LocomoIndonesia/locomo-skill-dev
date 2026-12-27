# Locomo.Skill-Dev — Overview

`locomo-skill-dev` adalah versi ringan portabel dari **Locomo Agent OS (`v12.5`)**. Ia berjalan langsung di proyek apa pun tanpa Docker, PostgreSQL, atau Ollama (**`[DRIVERLESS MODE]`**), dan otomatis naik kelas ketika `locomo.agent` Full aktif di `http://127.0.0.1:8000`.

## Perintah On-Demand
| Perintah | Fungsi |
| :--- | :--- |
| `locomo help` / `locomo.agent help` | Menu perintah & status mode (`Portable` vs `Full OS`) |
| `locomo docs [topic]` | Baca panduan spesifik (`getting-started`, `workflows`, `deploy`, `troubleshooting`) |
| `locomo skills [query]` | Cari pustaka skill eksternal resmi (offline-first) |
| `locomo bootcheck` | Verifikasi `.locomo`, Trinity Memory, dan Gateway `:8000` |
| `./install.sh --update` | Update skill & sinkronisasi ulang semua agent global |

## Tiga Lapisan Memori (3-Tier Brain Resolution)
1. **Gateway API** (`http://127.0.0.1:8000/memory/cortex?project_code=...`) bila Full OS aktif.
2. **Global Home** (`~/.locomo.agent/docs/{project_code}/`) bila `[DRIVERLESS MODE]`.
3. **Workspace Fallback** (`.docs/.locomo/`) bila sandbox agent melarang akses keluar folder proyek.
