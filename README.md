# Grassmannian equidistribution of closed geodesics for generic metrics on surfaces

The draft's network (100 statements, 16 cited works, 234 dependencies), read with CloK's network reader. The reader is a copy of the
files CloK-Website uses for `/network/<name>` (taken on 2026-12-11 from CloK-Website at commit 9e78166, with `@clok/astrolabe` from its
`vendor/`); nothing here reads from CloK-Lab.

    npm install        # once
    npm run dev        # http://localhost:3011/

| Folder | What |
|---|---|
| `vault/` | The network in CloK's vault format: numbered sections, `GEHypergraph/atoms` (one card per statement), `GEHypergraph/edges`, `bibliography/references` |
| `source/` | `data.json` (the content), `build_data.py` (writes it), `make_vault.py` (writes `vault/` from it) |
| `.compiled/` | What the reader reads, compiled from `vault/` by `scripts/vault-export.mjs` (CloK-Website's) |
| `src/`, `public/`, `vendor/` | The reader: the `/network/[slug]` page, the four API routes it calls, and what they import |

After changing `source/build_data.py`: `python3 source/build_data.py && npm run network`.
