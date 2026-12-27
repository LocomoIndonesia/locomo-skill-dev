# Deploy Playbook (3 Track)

> **Wajib `[DESTRUCTIVE_GATE]`:** Semua deploy produksi dan migrasi DB destruktif memerlukan konfirmasi eksplisit manusia.

## Track A: Shared Hosting / cPanel / DirectAdmin (FTPS, Tanpa Docker)
1. Samakan versi PHP/Node lokal dengan server (MultiPHP / Node Selector).
2. Bangun aset lokal (`npm run build`, `composer install --no-dev --optimize-autoloader`).
3. Jangan pernah commit/paste `.env` atau kredensial FTPS ke Git/chat.
4. Upload file berubah secara atomik via FTPS, lakukan *cache busting*, dan bersihkan cache framework.
5. Smoke test HTTP `200`, aset CSS/JS, dan 1 alur kritis.

## Track B: VPS / Cloud VM (Docker Compose / Systemd)
1. Ambil backup/snapshot DB sebelum migrasi.
2. Pastikan `.env` berizin `chmod 600`; bind port DB (`5432`/`3306`) & Redis (`6379`) ke `127.0.0.1`/internal network.
3. Pull/deploy commit terpin → migrasi aditif → reload service → verifikasi `/health`; siapkan perintah rollback.

## Track C: Modern PaaS / Edge (Vercel, Cloudflare, Railway, Fly.io)
1. Pisahkan env *build-time* vs *runtime* (secret dilarang masuk prefix `VITE_*` / `NEXT_PUBLIC_*`).
2. Deploy ke *Preview URL* terlebih dahulu, verifikasi log, baru promosikan ke *Production*.
