# imart

Toko online dengan asisten AI.

## Prasyarat

- Node 24 (`nvm use`)
- pnpm 12.26.0, dikunci lewat `packageManager` (`corepack enable` sekali saja)
- Docker dengan Compose v2, untuk layanan pendukung di `infra/`

## Perintah

| Perintah                      | Fungsi                                          |
| ----------------------------- | ----------------------------------------------- |
| `pnpm install`                | Pasang dependensi seluruh workspace             |
| `pnpm dev`                    | Jalankan semua app dan library dalam mode watch |
| `pnpm build`                  | Build semua paket (ter-cache oleh Turborepo)    |
| `pnpm typecheck`              | Typecheck semua paket                           |
| `pnpm test` / `pnpm test:e2e` | Tes unit / tes e2e                              |
| `pnpm lint` / `pnpm lint:fix` | Oxlint type-aware; gagal bila ada warning       |
| `pnpm format`                 | Format seluruh repo dengan Oxfmt                |
| `pnpm format:check`           | Cek format tanpa mengubah file                  |

Satu paket saja: `pnpm --filter @imart/api dev`.

## Layanan pendukung (Docker)

`pnpm dev` tidak menyalakan Docker; jalankan `pnpm infra:up` lebih dulu. Perintah itu menunggu sampai semua service healthy.

| Service    | Alamat di host                                  | Kredensial dev                                     |
| ---------- | ----------------------------------------------- | -------------------------------------------------- |
| PostgreSQL | `localhost:5432`                                | db/user `imart` / `imart`; `keycloak` / `keycloak` |
| Redis      | `localhost:6379`                                | —                                                  |
| Keycloak   | http://localhost:8080                           | `admin` / `admin`                                  |
| OpenSearch | http://localhost:9200                           | — (plugin security dimatikan)                      |
| Mailpit    | SMTP `localhost:1025`, UI http://localhost:8025 | —                                                  |

| Perintah           | Fungsi                                        |
| ------------------ | --------------------------------------------- |
| `pnpm infra:up`    | Nyalakan semua service, tunggu sampai healthy |
| `pnpm infra:down`  | Matikan service, data tetap ada               |
| `pnpm infra:ps`    | Status service                                |
| `pnpm infra:logs`  | Ikuti log                                     |
| `pnpm infra:reset` | Matikan dan hapus semua data (volume)         |

Bila ada port yang bentrok, salin `infra/.env.example` ke `infra/.env` dan ubah port di sana.

## Lint, format, dan pre-commit

Konfigurasi ada di root dan berlaku untuk seluruh repo: `.oxlintrc.json` (Oxlint, type-aware lewat `oxlint-tsgolint`) dan `.oxfmtrc.json` (Oxfmt, `printWidth` 100, kutip tunggal). Versi keduanya dikunci persis.

`pnpm install` memasang hook pre-commit (Lefthook, `lefthook.yml`): file yang di-stage diformat otomatis lalu di-stage ulang, dan commit ditolak bila Oxlint menemukan error. Lint type-aware membaca tipe library `@imart/*` dari `dist/`, jadi jalankan `pnpm build` sekali setelah clone.

## CI

`.github/workflows/ci.yml` jalan di setiap pull request dan setiap push ke `master`: build, `pnpm lint`, `pnpm format:check`, typecheck, lalu tes unit dan e2e. Di pull request, typecheck dan tes hanya dijalankan untuk paket yang berubah (`turbo --affected`); di `master` untuk semua paket. Untuk mengulang pengecekan yang sama di lokal:

```sh
pnpm build && pnpm lint && pnpm format:check && pnpm typecheck && pnpm test && pnpm test:e2e
```

## Struktur

- `apps/api` — REST API NestJS (port 3001; `GET /healthz`)
- `apps/mcp`, `apps/web` — belum diisi (S5-01, S0-10)
- `libs/{domain,auth,contracts,db,common}` — library bersama `@imart/*`, di-build ke `dist/` dan dipakai app lewat `workspace:*`
