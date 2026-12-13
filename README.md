# A C∞-Closing Lemma and Equidistribution for Geodesic Flows on Surfaces

The paper in `paper/` as a network (its statements, their proofs, the passages it refers back to, its references and the
dependencies between them), read with CloK's network reader. The reader is a copy of the files CloK-Website uses for
`/network/<name>` (taken on 2026-12-11 from CloK-Website at commit 9e78166, with `@clok/astrolabe` from its `vendor/`); nothing here
reads from CloK-Lab.

    npm install        # once
    npm run dev        # http://localhost:3011/

| Folder | What |
|---|---|
| `paper/` | The paper: `main.tex`, the sections it inputs, `references.tex`, and `main.pdf` |
| `vault/` | The network in CloK's vault format: numbered sections, `GEHypergraph/atoms` (one card per statement), `GEHypergraph/edges`, `bibliography/references` |
| `source/` | `build_data.py` (reads the paper's LaTeX and writes `data.json`), `data.json` (the content), `make_vault.py` (writes `vault/` from it) |
| `.compiled/` | What the reader reads, compiled from `vault/` by `scripts/vault-export.mjs` (CloK-Website's) |
| `src/`, `public/`, `vendor/` | The reader: the `/network/[slug]` page, the four API routes it calls, and what they import |

After changing the paper: `python3 source/build_data.py && npm run network`.
