# A C∞-Closing Lemma and Equidistribution for Geodesic Flows on Surfaces

The paper in `paper/` as a network (its statements, their proofs, the passages it refers back to, its references and the
dependencies between them), read with CloK's network reader. The reader in `reader/` is a copy of the files CloK-Website uses for
`/network/<name>` (taken on 2026-12-11 from CloK-Website at commit 9e78166, with `@clok/astrolabe` from its `vendor/`); nothing here
reads from CloK-Lab.

    npm --prefix reader install      # once
    npm --prefix reader run dev      # http://localhost:3011/

| Folder | What |
|---|---|
| `paper/` | The paper: `main.tex`, the sections it inputs, `references.tex`, and `main.pdf` |
| [overleaf/](overleaf/main.tex) | Independent working draft for Overleaf. |
| [handwritten_paper_Yangyang/](handwritten_paper_Yangyang/) | Yangyang Li’s [draft](handwritten_paper_Yangyang/main.tex) and a separate AI-generated manuscript. Keep both files under their original names so future updates land here. The reader uses only `paper/`. |
| `source/` | `build_data.py` (reads the paper's LaTeX and writes `data.json`), `data.json` (the content), `make_vault.py` (writes `vault/` from it) |
| `vault/` | The network in CloK's vault format: numbered sections, `GEHypergraph/atoms` (one card per statement), `GEHypergraph/edges`, `bibliography/references` |
| `reader/` | The reader, laid out as in CloK-Website: the `/network/[slug]` page, the API routes it calls and what they import (`src/`, `public/`, `vendor/`), `scripts/vault-export.mjs` (CloK-Website's compiler), and `.compiled/`, what the reader reads, compiled from `vault/` |

After changing the paper: `python3 source/build_data.py && npm --prefix reader run network`.
