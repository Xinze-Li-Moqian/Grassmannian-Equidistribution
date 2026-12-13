# PROGRESS.md — after parts 1 and 2

Date: 2026-12-12. Parts 1 (the audit in the data) and 2 (the reader) are done and checked; part 3 (the repair of G1 and its re-audit) follows.

## What exists now

- **The draft's own text.** `source/draft/` holds the fourteen pages transcribed verbatim (statements, proofs, displays with their numbers, page breaks), checked against `paper/draft.pdf` page by page by independent readers; no correction was needed. The reader shows the draft in its own words; the extraction's paraphrases of the numbered statements and of §1.1 are gone.
- **Three layers, kept apart.** `source/extraction.py` (what the extraction of 2026-12-11 wrote), `source/audit.py` (the audit), `source/build_data.py` (assembles them, reading statuses, ledger texts, repair items and source checks verbatim from `audit/*.md`). Every text in the reader is labelled Draft, Extraction or Audit.
- **The audit in the data.** Every node has an `audit` field in its card record: status (copied from the ledger), ledger entries carried and their texts, what stands between the entry and `VERIFIED`, where an inherited status comes from (Theorem 1.2 from P3.5 through G1; Theorem 1.1 from T1.2), findings, repairs, the check of `DEPENDENCIES.md` for cited works and quotations. New node kinds: `finding` (G1, E1, M1–M11), `repair` (R1–R9, text from `REPAIR_PLAN.md`), `example` (13: the eleven tests of the ledger's Phase III, the hypotheses of Proposition 3.4, the constants checked by several scripts), and audit-added `work` nodes (Bonahon 1986, Howard, Hörmander, Green 1954, Contreras–Paternain, Contreras–Mazzucchelli, De Rosa–Halavati, Rodriguez Hertz–Rodriguez Hertz–Wu, Flaminio 1992, Katok–Knieper–Weiss 1991). Nodes added for ledger content that had none: I-g (`step-no-focal`) and the two `VERIFIED` sub-cases of Theorem 1.1 (`t11-sphere`, `t11-interior`); the missing route of Theorem 1.1 on $S^2$, $\mathbb{RP}^2$ through Corollary 6.1 and [11] is `t11-sphere`.
- **Arguments the audit supplies** (M1–M7, M9–M11) are separate blocks after the draft's proof, labelled Audit; M8 is a finding whose argument the audit does not give.
- **`audit/MAPPING.md`** is written by `build_data.py` from the data: all 48 ledger ids (none without a node), all 163 nodes, edge reconciliation, statistics.
- **The scripts of `audit/scripts/`** were each run once (Python 3.12 with numpy, scipy, sympy, mpmath in a scratch environment); a summary of each run is on the example it belongs to.
- **The reader** was rewritten (below).

## Corrections of the extraction's text (27)

Found by comparing every node's text and written-out proof with the draft and with the ledger's reconstructions (four reviewers, two judges; five proposals were rejected, three were narrowed). Each is applied by `build_data.py` from `source/audit.py` and shown on the node ("Corrected against the audit").

| Node | Field | Reason |
|---|---|---|
| `lem-3-3` | expansion | Garbled prime: the draft's proof of Lemma 3.3 (p. 5) has $j''+K_g(\gamma_z(t))j=0$. |
| `prop-3-4` | expansion | Outside the analytic region $u$ is only a distribution; the ledger (P3.4) limits the conclusion to the points of $W^u(\Gamma)$ in the analytic region. |
| `prop-3-5` | expansion | The genericity of Kupka–Smale with twist is in the Introduction of [6], attributed there to Contreras–Paternain, not in its Theorem A (ledger C2.3b; DEPENDENCIES.md [6]). |
| `prop-3-5` | expansion | The orbit continues because it is nondegenerate; only the strict index inequality persists because it lives on a fixed compact time interval (draft p. 3; ledger P3.5). |
| `lem-5-2` | expansion | For an oriented class the ledger (L5.2) excludes reversal and gives the reason. |
| `lem-5-2` | expansion | The draft (p. 11): "On the entire trace $f=df=0$, and $\Delta_g f=-\chi$ on the chosen arc" (also ledger L5.2). |
| `w2-cor42` | statement | The draft quotes [2] under "Suppose for the moment that $M$ is oriented" (p. 3); the setting of [2] is a closed oriented surface (DEPENDENCIES.md [2]). |
| `w6-thmA` | label | The statement is the genericity statement of the Introduction of [6], attributed there to Contreras–Paternain; Theorem A of [6] is the homoclinic statement (ledger C2.3b, C2.3d; DEPENDENCIES.md [6]). |
| `w6-thmA` | statement | The parenthesis was a definition of Kupka–Smale that the draft does not give (p. 3: "is Kupka–Smale"), and weaker than the one [6] uses (DEPENDENCIES.md [6]: multipliers of every periodic orbit not roots of unity). |
| `w6-homoclinic` | statement | The draft (p. 3) says "a Kupka–Smale surface metric"; Theorem A of [6] is for closed surfaces, the nonorientable ones through a double cover (DEPENDENCIES.md [6]). |
| `w7-spec` | statement | In the draft (p. 2) "These strips have Liouville measure zero" is a sentence of its own that cites nothing; it is part of the claim I-g, carried by its own node. |
| `w8-sec23` | statement | Without reversal symmetry the mode-0 equation $\eta_-\mu_1=0$ need not hold (ledger C2.2d), and [8] symmetrizes (DEPENDENCIES.md [8]). |
| `w11-thm11` | statement | [11, Theorem 1.1] is stated for $f\in C^\infty(M)$; the extension to continuous $f$ is by density and bounded mass (DEPENDENCIES.md [11]; ledger C3.2). |
| `w12-finsler` | statement | The node stated as a fact of [12] what is the draft’s attribution (p. 2); the audit did not find the passage in the cited version (finding E1). |
| `w15-b2` | statement | The derivative bounds do not make $\{\chi_Nu\}$ bounded in $\mathcal E'$; [15, Prop. B.2] asks for a bounded sequence equal to $u$ near the point (DEPENDENCIES.md [15]), and the draft proves boundedness separately (proof of Lemma 3.3). |
| `def-p` | statement | The draft (p. 3) calls $\mathcal P_g$ "the compact set"; convexity is in neither the draft nor the audit (ledger C2.1b: compactness). |
| `def-p` | where | The name $\mathcal P_g$ and its compactness first appear on p. 3, §2.1. |
| `step-2-3` | expansion | Garbled prime: $2jj'ww'=jj'(w^2)'$ (ledger C2.1d: one integration by parts using $j''+Kj=0$). |
| `step-2-3` | expansion | Garbled prime: the integration by parts gives $-\int\bigl((j')^2+jj''\bigr)w^2$ (ledger C2.1d). |
| `step-2-3` | expansion | Garbled prime: $\int(b')^2=\int j^2(w')^2-\int jj''w^2$, then $j''=-Kj$ (ledger C2.1d). |
| `step-3-1` | where | Everything in this node is on p. 4 of the draft. |
| `step-double-cover` | where | The reduction to the orientation cover is made in the proofs of Lemma 3.1 (p. 5) and Proposition 3.5 (pp. 6–7), for Hopf’s theorem (p. 12) and in the proof of Corollary 6.1 (p. 13). |
| `step-4-1` | expansion | The covering was the wrong way round: $\pi_1(\widehat M)$ has index 2, so a fundamental domain upstairs is two copies of one downstairs (ledger C4b). |
| `step-lines` | expansion | "Meet at most once" follows from the uniqueness of the geodesic between two points of $\widetilde M$; divergence of rays [13, Prop. A.1] is used only for a crossing with a shared endpoint (ledger C4.1a). |
| `step-lines` | expansion | The converse missed the case of a shared endpoint, the one that needs [13] (ledger C4.1a). |
| `step-5-4` | expansion | (4.1) is the identity $i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)$; the nonorientable density statement is $(w_n/2)c_n\to C$ (draft p. 7). |
| `step-hopf-empty` | where | The whole paragraph is on p. 12 of the draft. |

Not corrections of content, but changed in form: fifteen titles that wrote formulas as plain text are now typeset; the label of `w6-thmA` no longer calls the genericity statement "Theorem A".

## Format decisions (asked and answered)

- The card record has a new key `audit`; the badge is the *audit badge*, showing the ledger's status word. The old `state` key (Lean) is gone with the Lean code.
- New kinds `finding` (with a class gap, error or omission), `repair`, `example`.
- Text supplied by the audit, and later the repairs, are blocks of their own after the draft's proof, never mixed into it.
- A node no ledger entry is about has no ledger status (neutral badge *no ledger entry*); for a work or a quotation the check of `DEPENDENCIES.md` is shown in its own words.

## Architecture and why

- **Pipeline kept, formats replaced.** `build_data.py → data.json → make_vault.py → vault/ → vault-export.mjs → .compiled/…/network.json`, as the task's commands require. The vault is now a faithful Markdown copy of the data (JSON front matter, statement, labelled parts); the export renders every text once with remark and KaTeX and **fails on any formula KaTeX cannot render**, so the reader cannot show a formula error. "Used in", reading order and places are computed in the export, never stored.
- **Provenance by source file.** Whether a text is the draft's, the extraction's or the audit's is decided by the file it comes from, not by a flag someone could forget; corrections of the extraction are data in `audit.py` applied to the untouched extraction text, so the original stays visible in git and each change carries its reason.
- **Statuses read, not typed.** Ledger statuses, status lines, open obligations, inheritance, repair texts and source checks are parsed from the audit's files at every build; only the correspondence ledger id → node is written by hand.
- **The reader**: Next.js with a real route per section (`/read/<section>`, prerendered) and `/graph`; three columns (contents by part with GAP/ERROR counts, the text, what is on the page with badges). One card component (`NodeCard`) is used in the text, in the hovering stack and beside the graph. One store (zustand) holds all interaction state: the stack of cards, the node cache, the theme and the graph's choices. One engine (`Cards.tsx`) handles every link to a node by event delegation, wherever it is. One stylesheet with one set of tokens for both themes. Tailwind, react-markdown, the CloK workspace, the Lean code and the old API routes were removed.
- **Graph colouring by audit status** is computed by the reader on the server: `@clok/astrolabe` takes colours from a closed catalogue, so the reader builds the presentation and replaces the colours and the legend (GAP and ERROR also get a double ring, so colour is not the only cue).
- **Generated files leave git.** `vault/` and `.compiled/` are ignored and untracked; `source/data.json` stays tracked as the assembled data.

## Differences from the free-boundary reader (looked at side by side before the rewrite)

| Reference | Here | Done? How |
|---|---|---|
| Three columns: contents, chapter, on this page | the old reader had a multi-pane workspace | Done. The contents also count GAP/ERROR statements per section; "on this page" shows each statement's badge |
| Hash routes `#/s/<chapter>/<id>` | — | Done better: real, prerendered routes `/read/<section>#<id>`; links navigate on the client; back and forward work |
| The paper's own numbering and text | the old reader showed derived numbers and the extraction's paraphrases | Done: the draft's text verbatim and its numbering; plus provenance labels, which the reference does not have |
| Statements as in-text cards with folded proof | — | Done; also folded: the extraction's written-out proof, the audit's supplied arguments, corrections, the audit panel, each labelled |
| Hover cards: delay, intent, nested layers, click pins, Escape layer by layer, title goes to the place | none in the old reader | Done with the same behaviour, more robust: one engine for every link; the intent test casts the pointer's motion against the open card from any side (the reference only from the side); a repeated pointerover does not restart the delay; the card's markup is memoised so it never replaces the link a deeper card was opened from; Escape gives the focus back without reopening the card; the card widens while a proof is open |
| "Used in" with a preview of the citing passage | — | Partly: the list of statements that use the node (from the edges, in reading order); hovering an entry opens its card, clicking pins it. Not done: a passage-level preview with the reference highlighted |
| Parts of formulas are links | — | Not done: the data has no annotations of formula parts, and inventing them would put content into the draft |
| Citations link out; the bibliography is a list | — | Done better: a citation opens the quoted statement's card with the source check of `DEPENDENCIES.md`; each reference is a card |
| No graph | the old graph had no audit and shrank after a layout change | Done: graph with an audit-status colouring, the same card beside it; it has its own page, so the size problem is gone |
| Dark theme only, Computer Modern | — | One token set, dark and light; STIX Two Text for reading |
| Mobile bottom sheet, 44 px targets, reduced motion | — | Done |

## Checks (criteria 1–4)

1. `audit/MAPPING.md`: 48/48 ledger ids mapped, 0 without a node; 163 nodes, by status `VERIFIED` 59, `GAP` 4, `ERROR` 1, `NOT CHECKED` 4, no ledger entry 95 (each explained in its section D).
2. `python3 source/build_data.py && npm run network`: no errors (163 nodes, 1858 formulas rendered); `npx tsc --noEmit` and `npm run build` pass.
3. At http://localhost:3011 every one of the 14 sections was opened: `.katex-error` = 0 on each; no console error on any page, the graph and a 404 included. Exercised by hand with the mouse: hover delay (no card at once, a card after it), moving into the card keeps it, a link inside a card opens a second card, a click pins, the pointer can leave a pinned card. Exercised by events from the page: Escape closes one layer at a time and returns the focus, "Used in" and its entries, pressing outside closes the cards, the card title goes to the statement and closes the cards, the GAP badge of Theorem 1.2 goes to G1. Narrow screen: the card becomes a bottom sheet. Graph: audit colouring with legend, double rings on GAP and ERROR, selecting a node shows its card.
4. All eleven scripts ran (exit 0); summaries are on the example nodes.

## Next: part 3

Repair G1 by the route of R1 in the smooth category, with the sources actually opened; carry out R2–R9 where writing suffices, as versions beside the draft; two independent re-audits; `audit/REAUDIT.md`; statuses changed only as it says. Priority-4 items stay for the author.
