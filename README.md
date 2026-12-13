# Grassmannian equidistribution of closed geodesics for generic metrics on surfaces

A reader for a draft of fourteen pages (`paper/draft.pdf`), its dependency network and its audit (`audit/`). The draft is shown in its
own words, section by section, with every numbered statement in place; every reference to a statement, a formula or a cited result
opens that node's card on hover. Each statement carries the audit's status. Texts written by the draft, by the extraction of the
network and by the audit are kept apart and labelled wherever they appear.

    npm install
    python3 source/build_data.py && npm run network     # after any change under source/
    npm run dev                                         # http://localhost:3011/

`npm run build` checks types and builds; `NEXT_DIST_DIR=.next-check npm run build` does it beside a running dev server.

## Where things are

| Path | What |
|---|---|
| `source/draft/` | The draft's text, transcribed verbatim from `paper/draft.pdf`: one file per section, with its statements, proofs and page breaks marked |
| `source/extraction.py` | What the extraction of 2026-12-11 made of the draft: the nodes read from the running text, titles, dependencies, the proofs it wrote out, and how the draft refers to nodes (equation numbers, citations, phrases) |
| `source/audit.py` | The audit's part: which ledger entry each node carries, the findings, the added nodes (sub-cases, examples, sources), the arguments the audit supplies, the corrections of the extraction made against the audit, the runs of `audit/scripts/`, and the Audit sections of the reader |
| `source/build_data.py` | Puts the three together into `source/data.json`, reading statuses, ledger texts, repair items and source checks verbatim from `audit/*.md`; checks every reference; writes `audit/MAPPING.md` (with `source/mapping.py`) |
| `source/make_vault.py` | Writes `vault/`: the same network as Markdown, one card per node (readable in Obsidian) |
| `scripts/vault-export.mjs` | Compiles `vault/` into `.compiled/grassmannian-equidistribution/network.json`: renders all text and formulas once (a formula KaTeX cannot render stops the compilation) and computes what is derived, such as "Used in" |
| `src/` | The reader (Next.js): `/read/<section>`, `/graph`, and two API routes for the cards and the graph |
| `audit/` | The audit (read-only), and the files written for it: `MAPPING.md`, `PROGRESS.md` |

`vault/` and `.compiled/` are generated and not kept in git.
