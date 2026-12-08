# imart

Toko online dengan asisten AI. Dokumen produk dan rencana ada di `docs/`.

## Prasyarat

- Node 24 (`nvm use`)
- pnpm 12.26.0, dikunci lewat `packageManager` (`corepack enable` sekali saja)

## Perintah

| Perintah | Fungsi |
| --- | --- |
| `pnpm install` | Pasang dependensi seluruh workspace |
| `pnpm dev` | Jalankan semua app dan library dalam mode watch |
| `pnpm build` | Build semua paket (ter-cache oleh Turborepo) |
| `pnpm typecheck` | Typecheck semua paket |
| `pnpm test` / `pnpm test:e2e` | Tes unit / tes e2e |

Satu paket saja: `pnpm --filter @imart/api dev`.

## Struktur

- `apps/api` — REST API NestJS (port 3001; `GET /healthz`)
- `apps/mcp`, `apps/web` — belum diisi (S5-01, S0-10)
- `libs/{domain,auth,contracts,db,common}` — library bersama `@imart/*`, di-build ke `dist/` dan dipakai app lewat `workspace:*`
