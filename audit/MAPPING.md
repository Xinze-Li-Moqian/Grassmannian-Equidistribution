# MAPPING.md — ledger claims ↔ network nodes

Every claim id of `audit/CLAIM_LEDGER.md` (audit of 2026-12-11) against the nodes of `source/data.json`, and every node against the ledger. `source/build_data.py` writes this file each time it assembles the data, from the correspondence in `source/audit.py`; statuses and ledger texts are read from the ledger itself, and every edge path quoted in section E is checked to exist. Do not edit it by hand.

The network has 169 nodes. Its numbered statements are in the draft's own words, transcribed from `paper/draft.pdf` (`source/draft/`); the other statements of the draft are in the words of the extraction of 2026-12-11 (`source/extraction.py`), corrected against the audit where they were wrong; the findings, repairs, examples and sources are the audit's (`source/audit.py`).

## Conventions

**Role of a node in a ledger entry.** `claim`: the node states the ledger claim, or a named fragment of it. `proof`: the entry audits the proof of the node (T1.2-proof, T1.3-proof, C6b). `step`: a step of the claim's own argument that the extraction made into a node; the ledger audits it inside this entry. `input`: the entry names the node as something the claim uses (a quoted source, a standard fact, a definition) without auditing it. `case`: the node states one of the sub-cases that the entry lists with a status of its own ("Sub-cases with no open item").

**Relation.** Counted over the nodes with role `claim`, `proof` or `step`: *one-to-one*, *one-to-many*, *no node*. A node that carries more than one ledger id is *shared* (many-to-one).

**Status of a node** (the audit badge). The status of the ledger entry the node carries as `claim`, `proof` or `step`, copied verbatim, unless `audit/REAUDIT.md` changes it (section F lists every such change); `input` transfers none. Two nodes carry entries with different statuses (`thm-1-1`: T1.1 and C6b; `thm-1-2`: T1.2 and T1.2-proof); there the entry about the statement decides. A node that carries no entry has no ledger status (badge *no ledger entry*); section D says why for each. For works and quoted statements, the check of `DEPENDENCIES.md` is shown separately in its own words (CHECKED, NOT CHECKED, NOT FOUND) and is never turned into a ledger status. Findings, repairs and examples are the audit's own material and have no ledger status.

## A. Ledger → nodes

One line per ledger id, in the order of the ledger (48 ids).

| Ledger id | Status (ledger text) | Relation | Nodes carrying the entry | Nodes named as input |
|---|---|---|---|---|
| T1.1 | `GAP` — inherited from T1.2 (gap G1) on the part of $\mathcal C$ with $\chi(M)\le0$; the assembly itself (C6b) is reconstructed. Also uses C6a ([9], original not opened). | one-to-one; shared: `thm-1-1` | `thm-1-1` (claim) | — |
| T1.2 | `GAP` (inherited from P3.5, gap G1). Everything else in the chain is reconstructed. | one-to-one; shared: `thm-1-2` | `thm-1-2` (claim) | — |
| T1.3 | `VERIFIED` for $\chi(M)<0$, the only non-vacuous case. The internal argument was reconstructed in full by me and, independently, by the blind reviewer of §4–6 (no gap found by either); the two facts needed from Bonahon were confirmed in his 1986 paper (Props 4.4, 4.5, read in English translation). | one-to-one; shared: `thm-1-3` | `thm-1-3` (claim) | — |
| I-a | `VERIFIED` | one-to-many | `w11-thm11` (claim: [11, Theorem 1.1]); `w12-thm14` (claim: [12, Theorem 1.4]) | — |
| I-b | `VERIFIED` | one-to-one | `w10-thm` (claim) | — |
| I-c | `ERROR` (attribution) | one-to-one | `w12-finsler` (claim) | — |
| I-d | `VERIFIED` | one-to-one | `w4-question` (claim) | — |
| I-e | `VERIFIED` | one-to-one | `w14-question` (claim) | — |
| I-f | `VERIFIED` | one-to-one; shared: `cor-6-1` | `cor-6-1` (claim: the ledger writes "= C6.1") | `w2-lem52` ([2, Lemma 5.2]) |
| I-g | `NOT CHECKED` | one-to-one | `step-no-focal` (claim) | `w7-spec` ("cited items exist") |
| I-h | `VERIFIED` | one-to-one | `w8-thm11` (claim) | — |
| C2.1a | `VERIFIED`. | one-to-many; shared: `step-conj-open` | `step-co-dense` (claim: $\mathcal C\cup\mathcal O$ open and dense, $\partial\mathcal N$ nowhere dense); `step-conj-open` (claim: fragment: $\mathcal C$ open, $\mathcal N$ closed) | — |
| C2.1b | `VERIFIED`. | one-to-many | `step-2-1` (claim: closed-graph property (2.1)); `def-p` (claim: fragment: $\mathcal P_g$ is compact) | `def-y` (the radial identification with $Y$) |
| C2.1c | `VERIFIED`. | one-to-many; shared: `step-conj-open` | `step-conj-open` (claim: index characterization; openness and invariance); `def-index` (claim: fragment: a parallel unit normal exists regardless of orientability) | `std-morse-index` ("conversely Morse index theorem") |
| C2.1d | `VERIFIED`. | one-to-one | `step-2-3` (claim) | — |
| C2.2a | `VERIFIED`. | one-to-one | `def-fourier` (claim: (2.4)) | `w2-fourier` ("Matches [2, §2]") |
| C2.2b | `VERIFIED`. | one-to-one | `w2-cor42` (claim) | — |
| C2.2c | `VERIFIED`. | one-to-one | `def-modes` (claim: the properties stated with (2.5)) | — |
| C2.2d | `VERIFIED`. | one-to-one | `def-u` (claim) | — |
| C2.3a | `NOT CHECKED` (source not accessible; standard statement). | one-to-one | `w1-bumpy` (claim) | — |
| C2.3b | `VERIFIED` (as a statement of the source; the underlying reference was not opened). | one-to-one | `w6-thmA` (claim) | — |
| C2.3c | `VERIFIED`. | one-to-one | `w6-accum` (claim) | — |
| C2.3d | `GAP` (as used at finite regularity); `VERIFIED` for smooth Kupka–Smale metrics would require only the missing regularity statement. | one-to-one | `w6-homoclinic` (claim) | — |
| C2.3e | `VERIFIED`. | one-to-many | `w15-b2` (claim: bounded-sequence criterion); `w15-wf` (claim: covariance, microlocal ellipticity, empty $\mathrm{WF}_A$ ⇒ analytic) | — |
| C2.3f | `VERIFIED`. | one-to-one | `w15-d2` (claim) | — |
| L3.1 | `VERIFIED`. | one-to-many; shared: `step-double-cover` | `lem-3-1` (claim); `step-3-1` (step: reconstruction step 2: (3.1)); `step-double-cover` (step: reconstruction step 4: the nonorientable case) | `std-herglotz` (step 2: Abel means); `std-structure` (step 3: $[X,[X,V]]=-KV$) |
| C3.2 | `VERIFIED`. | one-to-many; shared: `step-weak-limit` | `cor-3-2` (claim); `step-weak-limit` (step: "any weak limit lies in $\mathcal P_g$") | `def-cumul` ("symmetrized cumulative measures") |
| L3.3 | `VERIFIED`. | one-to-many | `lem-3-3` (claim); `step-3-3` (step: reconstruction steps 1–2: (3.3) and the cutoffs) | `std-structure` (step 5); `std-sturm` (step 5) |
| P3.4 | `VERIFIED`. | one-to-one | `prop-3-4` (claim) | `std-stable` ("analytic stable-manifold theorem — uncited but standard"); `std-identity` (accumulating zeros) |
| P3.5 | `GAP` (G1). No other defect found. | one-to-one | `prop-3-5` (claim) | `w11-thm11` (Dep. [11]); `w16-thm1` (Dep. [16]); `w16-thm2` (Dep. [16]); `step-double-cover` (the nonorientable bullet, marked ✔); `std-ift` (persistence bullets, marked ✔) |
| T1.2-proof | `VERIFIED` given P3.5. | one-to-many; shared: `thm-1-2`, `step-weak-limit` | `thm-1-2` (proof); `step-bn-closed` (claim: fragment: $B_n$ is closed); `step-weak-limit` (step: "weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$") | `std-prokhorov` ("compactness of $\mathrm{Prob}(Y)$"); `def-y` ("weak continuity of $g\mapsto m_g$"); `def-cumul` ((3.4)) |
| C4a | `VERIFIED` (the facts, at statement level). The locator "[3, Propositions 2–3]" itself is unconfirmed. | one-to-one | `w3-currents` (claim) | `def-current` (restates the continuity of $i$) |
| C4b | `VERIFIED`. | one-to-one | `step-4-1` (claim) | — |
| C4.1a | `VERIFIED`. | one-to-one | `step-lines` (claim) | `w5-cor25` ("Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed"); `w5-prop26` (same sentence); `w13-a1` (same sentence); `std-morse-lemma` ("+ Morse lemma") |
| C4.1b | `VERIFIED`. | one-to-one; shared: `def-c-nu` | `def-c-nu` (claim) | — |
| C4.1c | `VERIFIED`. | one-to-many; shared: `def-c-nu` | `def-lg` (claim: (4.2), (4.5), $C_g=\tfrac2\pi\times$ customary); `step-crofton` (claim: (4.3), (4.4)); `def-c-nu` (claim: fragment: $C_g(\nu_\gamma)=c$) | `w5-liouville` ("Consistent with … [5, Def. 4.2, Prop. 4.4]") |
| L4.1 | `VERIFIED`. | one-to-many | `lem-4-1` (claim); `step-4-6` (step: formula (4.6)) | — |
| L4.2 | `VERIFIED`. | one-to-one | `lem-4-2` (claim) | — |
| P4.3 | `VERIFIED` (the only external input is that $i$ on currents is the mass of linked pairs modulo the group — definition — and classical geometry C4.1a). | one-to-many | `prop-4-3` (claim); `step-4-10` (step: reconstruction steps 1–2: (4.10)); `step-4-11` (step: steps 3–4: (4.11) and its limit); `step-4-13` (step: step 5: (4.13)); `std-sin` (step: step 5: (4.12)) | `def-current` ("$i$ on currents is the mass of linked pairs modulo the group — definition"); `std-measure` (Fatou; Lebesgue differentiation) |
| L5.1 | `VERIFIED`. | one-to-one | `lem-5-1` (claim) | — |
| L5.2 | `VERIFIED`. | one-to-one | `lem-5-2` (claim) | — |
| C5a | `VERIFIED`. | one-to-one | `step-5-3` (claim) | `std-variation` ("envelope formula") |
| P5.3 | `VERIFIED`. | one-to-many | `prop-5-3` (claim); `step-5-4` (step: (5.4)–(5.5)); `step-5-6` (step: (5.6)); `step-5-7` (step: (5.7)); `step-5-8` (step: (5.8)); `step-5-9` (step: (5.9)) | — |
| T1.3-proof | `VERIFIED`. | one-to-one; shared: `thm-1-3` | `thm-1-3` (proof) | `def-ek` (the sets $E_k$); `std-ift` ("nondegenerate continuation") |
| C6a | `NOT CHECKED` (original paper [9] not opened; the statement itself is confirmed as above). | one-to-many | `w9-hopf` (claim: Hopf's theorem); `step-hopf-empty` (claim: the deductions for $\chi>0$ and $\chi=0$) | `std-conformal` ("$K_{e^{2u}g}=-e^{-2u}\Delta u$") |
| C6b | `VERIFIED` (as a deduction from T1.2, T1.3, [11], C6a). | one-to-many; shared: `thm-1-1` | `thm-1-1` (proof); `step-indiv-cum` (claim: fragment: individual ⇒ cumulative) | `step-co-dense` ("$\partial\mathcal N$ is nowhere dense"); `std-baire` ("the Baire space $\mathrm{Met}^\infty(M)$"); `def-liouville` ("Full support of $\Lambda_g$"); `w11-thm11` ("Li–Staffa residual set") |
| C6.1 | `VERIFIED`. | one-to-many; shared: `cor-6-1`, `step-double-cover` | `cor-6-1` (claim); `step-double-cover` (step: "$\mathbb{RP}^2$ by equal-weight lift") | `w2-lem52` ("Source [2, Lemma 5.2] confirmed") |
| R6.2 | `VERIFIED` (trivial). | one-to-one | `rem-6-2` (claim) | — |

Remarks.

1. **C2.3b, C2.3c, C6a, C6b.** The extraction had already split the paragraph of §2.3 on [6] into three nodes: C2.3b is `w6-thmA`, C2.3c `w6-accum`, C2.3d `w6-homoclinic`. C6a is carried by `w9-hopf` (Hopf's theorem) and `step-hopf-empty` (the deductions); C6b by the proof of `thm-1-1` and `step-indiv-cum`.
2. **The claims of §1.1.** I-a to I-e and I-h are attributions: each attributed statement is a quoted node, which carries the entry. I-f is Corollary 6.1. I-g had no node; it is now `step-no-focal`. The extraction's paraphrase of §1.1 as one node (`rem-relation`) is gone: §1.1 is in the reader in the draft's own words, with each attribution linked.
3. **Entries on proofs.** T1.2-proof, T1.3-proof and C6b are carried by the proof of a theorem node, next to the entry on its statement.
4. **Sources.** A quoted statement carries a status only where the ledger has an entry for the quotation itself (C2.2b, C2.3a–f, C4a, C6a, I-a to I-e, I-h). Where an entry on the manuscript's own claim says its sources were confirmed (C2.2a, C4.1a, C4.1c, C6.1), the source nodes are inputs; section D quotes what the ledger says.

## B. Ledger content without an id

**Sub-cases of T1.1.** The entry T1.1 marks two sub-cases `VERIFIED` ("Sub-cases with no open item"). Each is a node attached to `thm-1-1`:

- `t11-sphere` — The case $M=S^2$, $\mathbb{RP}^2$ of Theorem 1.1; uses `cor-6-1`, `w11-thm11`.
- `t11-interior` — The case of Theorem 1.1 given by Theorem 1.3; uses `thm-1-3`, `step-indiv-cum`.

**Counterexample tests (Phase III).** The ledger's table "Counterexample tests carried out" has eleven rows; each is an example node, attached to the claims it tests. Two more example nodes hold what `AUDIT.md` §4 and §8.2 add: the hypotheses of Proposition 3.4, and the constants checked by several scripts.

| Example node | Ledger row | Attached to | Scripts |
|---|---|---|---|
| `ex-round-sphere` | Round $S^2$ | `cor-6-1`, `lem-3-1`, `lem-3-3` | none |
| `ex-sphere-of-revolution` | Sphere of revolution | `cor-6-1` | none |
| `ex-flat-torus` | Flat torus | `thm-1-2`, `prop-4-3`, `rem-6-2` | `blind-review-B/check_torus.py` |
| `ex-torus-of-revolution` | **Torus of revolution** (in $\mathcal C$, analytic) | `lem-3-1`, `w2-cor42`, `lem-3-3`, `prop-3-4`, `thm-1-2` | `first-pass/torus_rev.py` |
| `ex-torus-closed-form` | Torus of revolution, closed form (blind review A; re-derived by me) | `lem-3-1`, `thm-1-2` | `blind-review-A/s2_torus_rev.py` |
| `ex-liouville-tori` | Liouville tori (blind review A; not re-derived by me) | `thm-1-2` | `blind-review-A/s2_torus_rev.py` |
| `ex-drop-flip` | Drop flip-invariance (blind review A; checked) | `thm-1-2`, `lem-3-1`, `def-u` | none |
| `ex-drop-base-density` | Drop constancy of the base density (blind review A) | `lem-3-1`, `def-u` | none |
| `ex-hyperbolic` | Hyperbolic surfaces | `prop-4-3`, `w8-thm11` | none |
| `ex-atomic-fibres` | Atomic fibre measures | `step-4-13` | `first-pass/sanity.py`, `blind-review-B/check_fourier.py` |
| `ex-degenerate` | Inverse-hyperbolic orbit; one-sided geodesics; iterates | `prop-3-4`, `lem-5-2`, `step-4-1` | none |
| `ex-prop-3-4-hypotheses` | — (AUDIT.md §4, §8.2) | `prop-3-4`, `ex-torus-of-revolution` | none |
| `ex-constants` | — (AUDIT.md §4, §8.2) | `step-crofton`, `step-4-10`, `std-sin`, `step-4-13`, `step-3-1`, `std-structure`, `lem-5-2`, `lem-4-2`, `step-4-11`, `def-fourier` | `first-pass/sanity.py`, `blind-review-A/s1_structure.py`, `blind-review-A/s3_herglotz_atoms.py`, `blind-review-B/check_crofton.py`, `blind-review-B/check_crofton_curve.py`, `blind-review-B/check_fermi.py`, `blind-review-B/check_fourier.py`, `blind-review-B/check_kernel.py` |

The second-pass table of the ledger adds no claim; its content is with the entries it concerns.

## C. Nodes → ledger

All 169 nodes, by kind, in reading order. "Carries": the entries the node carries, with role. "Named in": the entries that name it as input.

### theorem (3)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `thm-1-1` | p. 1 | T1.1 (claim); C6b (proof) | — | `GAP` |
| `thm-1-2` | p. 2 | T1.2 (claim); T1.2-proof (proof) | — | `GAP` |
| `thm-1-3` | p. 2 | T1.3 (claim); T1.3-proof (proof) | — | `VERIFIED` |

### proposition (4)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `prop-3-4` | p. 6 | P3.4 (claim) | — | `VERIFIED` |
| `prop-3-5` | p. 6 | P3.5 (claim) | — | `GAP` |
| `prop-4-3` | p. 9 | P4.3 (claim) | — | `VERIFIED` |
| `prop-5-3` | p. 11 | P5.3 (claim) | — | `VERIFIED` |

### lemma (6)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `lem-3-1` | p. 4 | L3.1 (claim) | — | `VERIFIED` |
| `lem-3-3` | p. 5 | L3.3 (claim) | — | `VERIFIED` |
| `lem-4-1` | p. 8 | L4.1 (claim) | — | `VERIFIED` |
| `lem-4-2` | p. 9 | L4.2 (claim) | — | `VERIFIED` |
| `lem-5-1` | p. 10 | L5.1 (claim) | — | `VERIFIED` |
| `lem-5-2` | p. 11 | L5.2 (claim) | — | `VERIFIED` |

### corollary (2)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `cor-3-2` | p. 5 | C3.2 (claim) | — | `VERIFIED` |
| `cor-6-1` | p. 13 | I-f (claim: the ledger writes "= C6.1"); C6.1 (claim) | — | `VERIFIED` |

### remark (1)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `rem-6-2` | p. 13 | R6.2 (claim) | — | `VERIFIED` |

### definition (17)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `def-g1` | p. 1 | — | — | — |
| `def-liouville` | p. 1, (1.1) | — | C6b | — |
| `def-equidist` | p. 1, (1.2) | — | — | — |
| `def-nco` | p. 2, (1.3) | — | — | — |
| `def-flow` | p. 2 | — | — | — |
| `def-p` | p. 2, (1.4); p. 3 | C2.1b (claim: fragment: $\mathcal P_g$ is compact) | — | `VERIFIED` |
| `def-orbit` | p. 2, (1.5) | — | — | — |
| `def-y` | p. 3, §2.1 | — | C2.1b, T1.2-proof | — |
| `def-index` | p. 3, (2.2) | C2.1c (claim: fragment: a parallel unit normal exists regardless of orientability) | — | `VERIFIED` |
| `def-fourier` | p. 3, (2.4) | C2.2a (claim: (2.4)) | — | `VERIFIED` |
| `def-modes` | p. 4, (2.5) | C2.2c (claim: the properties stated with (2.5)) | — | `VERIFIED` |
| `def-u` | p. 4, (2.6)–(2.7) | C2.2d (claim) | — | `VERIFIED` |
| `def-cumul` | p. 7, (3.4) | — | C3.2, T1.2-proof | — |
| `def-current` | p. 7 | — | C4a, P4.3 | — |
| `def-c-nu` | p. 8 | C4.1b (claim); C4.1c (claim: fragment: $C_g(\nu_\gamma)=c$) | — | `VERIFIED` |
| `def-lg` | p. 8, (4.2), (4.5) | C4.1c (claim: (4.2), (4.5), $C_g=\tfrac2\pi\times$ customary) | — | `VERIFIED` |
| `def-ek` | p. 12 | — | T1.3-proof | — |

### step (28)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `step-2-1` | p. 3, (2.1) | C2.1b (claim: closed-graph property (2.1)) | — | `VERIFIED` |
| `step-conj-open` | p. 3 | C2.1a (claim: fragment: $\mathcal C$ open, $\mathcal N$ closed); C2.1c (claim: index characterization; openness and invariance) | — | `VERIFIED` |
| `step-2-3` | p. 3, (2.3) | C2.1d (claim) | — | `VERIFIED` |
| `step-co-dense` | p. 2 and p. 13 | C2.1a (claim: $\mathcal C\cup\mathcal O$ open and dense, $\partial\mathcal N$ nowhere dense) | C6b | `VERIFIED` |
| `step-3-1` | p. 4, (3.1) | L3.1 (step: reconstruction step 2: (3.1)) | — | `VERIFIED` |
| `step-double-cover` | p. 5, pp. 6–7, pp. 12–13 | L3.1 (step: reconstruction step 4: the nonorientable case); C6.1 (step: "$\mathbb{RP}^2$ by equal-weight lift") | P3.5 | `VERIFIED` |
| `step-weak-limit` | p. 5 and p. 7 | C3.2 (step: "any weak limit lies in $\mathcal P_g$"); T1.2-proof (step: "weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$") | — | `VERIFIED` |
| `step-3-3` | p. 5, (3.3) | L3.3 (step: reconstruction steps 1–2: (3.3) and the cutoffs) | — | `VERIFIED` |
| `step-bn-closed` | p. 7 | T1.2-proof (claim: fragment: $B_n$ is closed) | — | `VERIFIED` |
| `step-4-1` | p. 7, (4.1) | C4b (claim) | — | `VERIFIED` |
| `step-lines` | p. 8 | C4.1a (claim) | — | `VERIFIED` |
| `step-crofton` | p. 8, (4.3)–(4.4) | C4.1c (claim: (4.3), (4.4)) | — | `VERIFIED` |
| `step-4-6` | p. 9, (4.6) | L4.1 (step: formula (4.6)) | — | `VERIFIED` |
| `step-4-10` | p. 9, (4.10) | P4.3 (step: reconstruction steps 1–2: (4.10)) | — | `VERIFIED` |
| `step-4-11` | p. 10, (4.11) | P4.3 (step: steps 3–4: (4.11) and its limit) | — | `VERIFIED` |
| `step-4-13` | p. 10, (4.13) | P4.3 (step: step 5: (4.13)) | — | `VERIFIED` |
| `step-5-3` | p. 11, (5.2)–(5.3) | C5a (claim) | — | `VERIFIED` |
| `step-5-4` | p. 11, (5.4)–(5.5) | P5.3 (step: (5.4)–(5.5)) | — | `VERIFIED` |
| `step-5-6` | p. 12, (5.6) | P5.3 (step: (5.6)) | — | `VERIFIED` |
| `step-5-7` | p. 12, (5.7) | P5.3 (step: (5.7)) | — | `VERIFIED` |
| `step-5-8` | p. 12, (5.8) | P5.3 (step: (5.8)) | — | `VERIFIED` |
| `step-5-9` | p. 12, (5.9) | P5.3 (step: (5.9)) | — | `VERIFIED` |
| `step-hopf-empty` | p. 12 | C6a (claim: the deductions for $\chi>0$ and $\chi=0$) | — | `NOT CHECKED` |
| `step-indiv-cum` | p. 13 | C6b (claim: fragment: individual ⇒ cumulative) | — | `VERIFIED` |
| `step-no-focal` | p. 2, §1.1 | I-g (claim) | — | `NOT CHECKED` |
| `t11-sphere` |  | T1.1 (case: sub-case) | — | `VERIFIED` |
| `t11-interior` |  | T1.1 (case: sub-case) | — | `VERIFIED` |
| `r1-generic` | Repair R1 | — | — | — |

### cited (29)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `w1-bumpy` | [1, §2, Theorem 1] | C2.3a (claim) | — | `NOT CHECKED` |
| `w2-fourier` | [2, Section 2] | — | C2.2a | — |
| `w2-cor42` | [2, Corollary 4.2] | C2.2b (claim) | — | `VERIFIED` |
| `w2-lem52` | [2, Lemma 5.2 and its proof] | — | I-f, C6.1 | — |
| `w3-currents` | [3, Propositions 2–3] | C4a (claim) | — | `VERIFIED` |
| `w4-question` | [4, Introduction, pp. 1699–1700] | I-d (claim) | — | `VERIFIED` |
| `w5-cor25` | [5, Corollary 2.5] | — | C4.1a | — |
| `w5-prop26` | [5, Proposition 2.6 and the following boundary discussion] | — | C4.1a | — |
| `w5-liouville` | [5, Proposition 4.1, Definition 4.2, Proposition 4.4] | — | C4.1c | — |
| `w6-thmA` | [6, Theorem A and p. 4 of arXiv v2] | C2.3b (claim) | — | `VERIFIED` |
| `w6-accum` | [6, p. 4 of arXiv v2] | C2.3c (claim) | — | `VERIFIED` |
| `w6-homoclinic` | [6, Theorem A] | C2.3d (claim) | — | `GAP` |
| `w7-spec` | [7, Theorems A and 5.1(iv),(vii), Corollary 6.4; Lemma 3.7, Corollary 3.8] | — | I-g | — |
| `w8-thm11` | [8, Theorem 1.1] | I-h (claim) | — | `VERIFIED` |
| `w8-sec23` | [8, Section 2.3] | — | — | — |
| `w9-hopf` | [9] | C6a (claim: Hopf's theorem) | — | `NOT CHECKED` |
| `w10-thm` | [10, Theorem 1.1 and Corollary 1.4] | I-b (claim) | — | `VERIFIED` |
| `w11-thm11` | [11, Theorem 1.1] | I-a (claim: [11, Theorem 1.1]) | P3.5, C6b | `VERIFIED` |
| `w12-thm14` | [12, Theorem 1.4] | I-a (claim: [12, Theorem 1.4]) | — | `VERIFIED` |
| `w12-finsler` | [12, paragraph after Theorem 1.2] | I-c (claim) | — | `ERROR` |
| `w13-a1` | [13, Proposition A.1 in the published version] | — | C4.1a | — |
| `w14-question` | [14, Introduction, final paragraph] | I-e (claim) | — | `VERIFIED` |
| `w15-wf` | [15, Section 2.3 and Appendix C] | C2.3e (claim: covariance, microlocal ellipticity, empty $\mathrm{WF}_A$ ⇒ analytic) | — | `VERIFIED` |
| `w15-b2` | [15, Proposition B.2] | C2.3e (claim: bounded-sequence criterion) | — | `VERIFIED` |
| `w15-d2` | [15, Proposition D.2] | C2.3f (claim) | — | `VERIFIED` |
| `w16-thm1` | [16, Section 8, Theorem 1] | — | P3.5 | — |
| `w16-thm2` | [16, Section 8, Theorem 2(a),(d)] | — | P3.5 | — |
| `r1-elliptic` | Contreras 2010, proof of Theorem C, p. 770 | — | — | — |
| `r1-homoclinic` | [6], arXiv v2, p. 2 (definitions, Theorem A) and p. 6 (nonorientable surfaces) | — | — | — |

### standard (15)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `std-morse-index` | used without a reference | — | C2.1c | — |
| `std-structure` | used without a reference | — | L3.1, L3.3 | — |
| `std-sturm` | used without a reference | — | L3.3 | — |
| `std-herglotz` | used without a reference | — | L3.1 | — |
| `std-stable` | used without a reference | — | P3.4 | — |
| `std-identity` | used without a reference | — | P3.4 | — |
| `std-prokhorov` | used without a reference | — | T1.2-proof | — |
| `std-baire` | used without a reference | — | C6b | — |
| `std-ift` | used without a reference | — | P3.5, T1.3-proof | — |
| `std-morse-lemma` | used without a reference | — | C4.1a | — |
| `std-measure` | used without a reference | — | P4.3 | — |
| `std-sin` | used without a reference | P4.3 (step: step 5: (4.12)) | — | `VERIFIED` |
| `std-gauss-bonnet` | used without a reference | — | — | — |
| `std-conformal` | used without a reference | — | C6a | — |
| `std-variation` | used without a reference | — | C5a | — |

### work (29)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `w1` | References, p. 13 | — | — | — |
| `w2` | References, p. 13 | — | — | — |
| `w3` | References, p. 13 | — | — | — |
| `w4` | References, p. 13 | — | — | — |
| `w5` | References, p. 13 | — | — | — |
| `w6` | References, p. 13 | — | — | — |
| `w7` | References, p. 13 | — | — | — |
| `w8` | References, p. 13 | — | — | — |
| `w9` | References, p. 13 | — | — | — |
| `w10` | References, p. 13 | — | — | — |
| `w11` | References, p. 13 | — | — | — |
| `w12` | References, p. 13 | — | — | — |
| `w13` | References, p. 14 | — | — | — |
| `w14` | References, p. 14 | — | — | — |
| `w15` | References, p. 14 | — | — | — |
| `w16` | References, p. 14 | — | — | — |
| `ref-bonahon-1986` |  | — | — | — |
| `ref-green-1954` |  | — | — | — |
| `ref-hormander` |  | — | — | — |
| `ref-contreras-paternain` |  | — | — | — |
| `ref-contreras-mazzucchelli` |  | — | — | — |
| `ref-contreras-mazzucchelli-c2` |  | — | — | — |
| `ref-howard` |  | — | — | — |
| `ref-de-rosa-halavati` |  | — | — | — |
| `ref-rhrhw` |  | — | — | — |
| `ref-flaminio-1992` |  | — | — | — |
| `ref-kkw-1991` |  | — | — | — |
| `ref-contreras-2010` |  | — | — | — |
| `ref-le-calvez-1991` |  | — | — | — |

### finding (13)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `G1` | Proof of Proposition 3.5, p. 6; §2.3, p. 4 | — | — | — |
| `E1` | §1.1, p. 2, first paragraph | — | — | — |
| `M1` | §2.2 | — | — | — |
| `M2` | Lemma 3.1 | — | — | — |
| `M3` | Lemma 3.3 | — | — | — |
| `M4` | Proposition 3.4 | — | — | — |
| `M5` | §4.1 | — | — | — |
| `M6` | Lemma 4.1 | — | — | — |
| `M7` | Proposition 4.3 | — | — | — |
| `M8` | §1.1 | — | — | — |
| `M9` | Lemma 5.2 | — | — | — |
| `M10` | (5.3), Proposition 5.3 | — | — | — |
| `M11` | Proposition 3.5 | — | — | — |

### repair (9)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `R1` | REPAIR_PLAN.md | — | — | — |
| `R2` | REPAIR_PLAN.md | — | — | — |
| `R3` | REPAIR_PLAN.md | — | — | — |
| `R4` | REPAIR_PLAN.md | — | — | — |
| `R5` | REPAIR_PLAN.md | — | — | — |
| `R6` | REPAIR_PLAN.md | — | — | — |
| `R7` | REPAIR_PLAN.md | — | — | — |
| `R8` | REPAIR_PLAN.md | — | — | — |
| `R9` | REPAIR_PLAN.md | — | — | — |

### example (13)

| Node | Where | Carries | Named in | Status |
|---|---|---|---|---|
| `ex-round-sphere` |  | — | — | — |
| `ex-sphere-of-revolution` |  | — | — | — |
| `ex-flat-torus` |  | — | — | — |
| `ex-torus-of-revolution` |  | — | — | — |
| `ex-torus-closed-form` |  | — | — | — |
| `ex-liouville-tori` |  | — | — | — |
| `ex-drop-flip` |  | — | — | — |
| `ex-drop-base-density` |  | — | — | — |
| `ex-hyperbolic` |  | — | — | — |
| `ex-atomic-fibres` |  | — | — | — |
| `ex-degenerate` |  | — | — | — |
| `ex-prop-3-4-hypotheses` |  | — | — | — |
| `ex-constants` |  | — | — | — |

## D. Nodes with no ledger entry

101 nodes carry no ledger entry: 96 of the draft, the extraction and the audit, and 5 added by the repairs. None of them states a claim the ledger lists.

**Entries of the draft's bibliography (16).** The ledger has no entry for a reference as such; `DEPENDENCIES.md` checks each, and its status line is quoted.

| Node | Reference | DEPENDENCIES.md, status line |
|---|---|---|
| `w1` | [1] Anosov | NOT CHECKED (section/theorem number unverified). **Remark:** the dependency can be removed altogether — condition (i) of the Kupka–Smale property in [6] already implies bumpiness — see REPAIR_PLAN R1. |
| `w2` | [2] Bohr–Lefeuvre–Paternain | CHECKED. |
| `w3` | [3] Bonahon | the two facts are CHECKED at statement level (1986 paper, in translation). The locator "[3, Propositions 2–3]" is NOT CHECKED; the manuscript should cite the 1986 paper for continuity (REPAIR_PLAN R9). |
| `w4` | [4] Contreras–Knieper–Mazzucchelli–Schulz | CHECKED. The manuscript's description is accurate. Not used in any proof. |
| `w5` | [5] Constantine | CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w6` | [6] Contreras–Oliveira | CHECKED at statement level with caveats 1–2. |
| `w7` | [7] Gelfert–Ruggiero | cited items CHECKED; the derived claim NOT CHECKED. Not used in any proof. |
| `w8` | [8] Han | CHECKED. Not used in any proof; decisive for the priority discussion (NOVELTY.md). |
| `w9` | [9] Hopf | original NOT CHECKED; statement confirmed through the exposition. Classical. |
| `w10` | [10] Irie | CHECKED. Context only. |
| `w11` | [11] Li–Staffa | CHECKED at statement level. |
| `w12` | [12] Liu–Liu | Theorem 1.4 CHECKED; the "even functions" attribution is recorded as citation error **E1** in the audit. No proof depends on it. |
| `w13` | [13] Mamani–Ruggiero | CHECKED (published version). |
| `w14` | [14] Marques–Neves–Song | CHECKED. Context only. |
| `w15` | [15] Strohmaier–Witten | CHECKED. |
| `w16` | [16] Whitney | CHECKED. |

**Quoted statements without an entry of their own (10).**

| Node | Locator in the draft | What the ledger says | DEPENDENCIES.md on the reference |
|---|---|---|---|
| `w2-fourier` | [2, Section 2] | C2.2a: the derived mode equations "match [2, §2]". | [2]: CHECKED. |
| `w2-lem52` | [2, Lemma 5.2 and its proof] | C6.1: "Source [2, Lemma 5.2] confirmed, including the remark that positive curvature is not used." Also the source of I-f. | [2]: CHECKED. |
| `w5-cor25` | [5, Corollary 2.5] | C4.1a: "Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed." | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w5-prop26` | [5, Proposition 2.6 and the following boundary discussion] | C4.1a: the same sentence. | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w5-liouville` | [5, Proposition 4.1, Definition 4.2, Proposition 4.4] | C4.1c: the normalisations are "consistent with … [5, Def. 4.2, Prop. 4.4]". | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w7-spec` | [7, Theorems A and 5.1(iv),(vii), Corollary 6.4; Lemma 3.7, Corollary 3.8] | I-g: "cited items exist; the lifting step is asserted, not proved". The claim I-g is `NOT CHECKED`; the cited items themselves are not. | [7]: cited items CHECKED; the derived claim NOT CHECKED. Not used in any proof. |
| `w8-sec23` | [8, Section 2.3] | Not named in the ledger. | [8]: CHECKED. Not used in any proof; decisive for the priority discussion (NOVELTY.md). |
| `w13-a1` | [13, Proposition A.1 in the published version] | C4.1a: the same sentence as `w5-cor25`; the evidence uses "divergence of rays (Green; [13, Prop. A.1])". | [13]: CHECKED (published version). |
| `w16-thm1` | [16, Section 8, Theorem 1] | P3.5: Dep. "[16]"; the bullet on Whitney is marked ✔. P3.5 itself is `GAP` (G1), for another step. | [16]: CHECKED. |
| `w16-thm2` | [16, Section 8, Theorem 2(a),(d)] | P3.5: as `w16-thm1`. | [16]: CHECKED. |

**Definitions (10).** They fix notation or are standard; the entries that use them are named.

- `def-g1` ($G_1(M)$, $\mathrm{Met}^\infty(M)$): not named.
- `def-liouville` (Liouville $m_g$, $\Lambda_g$ (1.1)): C6b.
- `def-equidist` (Equidistribution (1.2)): not named.
- `def-nco` ($\mathcal N,\mathcal C,\mathcal O$ (1.3)): not named.
- `def-flow` (Flow $\varphi^g_t$, reversal $R$): not named.
- `def-orbit` ($\nu_\gamma$, $\eta_\gamma$ (1.5)): not named.
- `def-y` (Common space $Y$): C2.1b, T1.2-proof.
- `def-cumul` (Cumulative measures $\mu_N$ (3.4)): C3.2, T1.2-proof.
- `def-current` (Geodesic currents; $i$): C4a, P4.3.
- `def-ek` ($E_k$): T1.3-proof.

**Standard facts (14).** They fix notation or are standard; the entries that use them are named.

- `std-morse-index` (Morse index theorem): C2.1c.
- `std-structure` (Structure equations of $SM$): L3.1, L3.3.
- `std-sturm` (Positive Jacobi solutions): L3.3.
- `std-herglotz` (Herglotz boundary values): L3.1.
- `std-stable` (Analytic stable manifolds): P3.4. DEPENDENCIES.md: "No citation in the manuscript. Standard."
- `std-identity` (Identity theorem): P3.4.
- `std-prokhorov` (Compactness of $\mathrm{Prob}(Y)$): T1.2-proof.
- `std-baire` (Baire category): C6b.
- `std-ift` (Continuation of periodic orbits): P3.5, T1.3-proof.
- `std-morse-lemma` (Morse lemma): C4.1a. DEPENDENCIES.md: "Classical; [13] Prop. A.1 covers the first."
- `std-measure` (Fatou, Lebesgue, dominated convergence): P4.3. DEPENDENCIES.md: "Used correctly."
- `std-gauss-bonnet` (Gauss–Bonnet): not named.
- `std-conformal` (Conformal curvature): C6a.
- `std-variation` (First and second variation): C5a. DEPENDENCIES.md: "Used correctly."

**Added by the audit (46).** Findings, repairs, examples, and the sources the audit read or recommends: the audit's own material, which no ledger entry is about.

`G1`, `E1`, `M1`, `M2`, `M3`, `M4`, `M5`, `M6`, `M7`, `M8`, `M9`, `M10`, `M11`, `ex-round-sphere`, `ex-sphere-of-revolution`, `ex-flat-torus`, `ex-torus-of-revolution`, `ex-torus-closed-form`, `ex-liouville-tori`, `ex-drop-flip`, `ex-drop-base-density`, `ex-hyperbolic`, `ex-atomic-fibres`, `ex-degenerate`, `ex-prop-3-4-hypotheses`, `ex-constants`, `ref-bonahon-1986`, `ref-green-1954`, `ref-hormander`, `ref-contreras-paternain`, `ref-contreras-mazzucchelli`, `ref-contreras-mazzucchelli-c2`, `ref-howard`, `ref-de-rosa-halavati`, `ref-rhrhw`, `ref-flaminio-1992`, `ref-kkw-1991`, `R1`, `R2`, `R3`, `R4`, `R5`, `R6`, `R7`, `R8`, `R9`.

**Added by the repairs (5).** Statements and sources that the repair of G1 (R1) adds, from `source/repair.py`; no ledger entry is about them, and their verdict is the re-audit's (section F).

`ref-contreras-2010`, `ref-le-calvez-1991`, `r1-generic`, `r1-elliptic`, `r1-homoclinic`.

## E. Dependency edges: the ledger against data.json

`data.json` has 360 edges: `about` (the statement names the target), `uses` (the proof uses it), `work` (a quoted statement and its reference), `read_at` (where the audit read a statement in place of the cited source). A node's findings, repairs and examples point to it through their `about`.

### E.1 The "Dep." lines of the ledger

| Entry | Depends on | Realized by |
|---|---|---|
| T1.1 | T1.2 | `thm-1-1` → `thm-1-2` |
| T1.1 | T1.3 | `thm-1-1` → `thm-1-3` |
| T1.1 | [11] | `thm-1-1` → `w11-thm11` |
| T1.1 | C6a | `thm-1-1` → `step-hopf-empty` → `w9-hopf` |
| T1.1 | C6b | `thm-1-1` → `step-indiv-cum` |
| T1.2 | P3.5 | `thm-1-2` → `prop-3-5` |
| T1.2 | C2.1b | `thm-1-2` → `step-bn-closed` → `step-2-1`; `thm-1-2` → `def-p` |
| T1.3 | P5.3 | `thm-1-3` → `prop-5-3` |
| T1.3 | L5.2 | `thm-1-3` → `lem-5-2` |
| L3.1 | C2.2b | `lem-3-1` → `w2-cor42` |
| L3.1 | C2.2d | `lem-3-1` → `def-u` |
| L3.1 | C2.1d | `lem-3-1` → `step-2-3` |
| L3.3 | C2.3e | `lem-3-3` → `w15-b2`; `lem-3-3` → `w15-wf` |
| L3.3 | C2.1d | `lem-3-3` → `step-2-3` |
| P3.4 | L3.3 | `prop-3-4` → `lem-3-3` |
| P3.4 | C2.3f | `prop-3-4` → `w15-d2` |
| P3.5 | C3.2 | `prop-3-5` → `cor-3-2` |
| P3.5 | [11] | `prop-3-5` → `w11-thm11` |
| P3.5 | C2.3a | `prop-3-5` → `w1-bumpy` |
| P3.5 | C2.3b | `prop-3-5` → `w6-thmA` |
| P3.5 | C2.3c | `prop-3-5` → `w6-accum` |
| P3.5 | C2.3d | `prop-3-5` → `w6-homoclinic` |
| P3.5 | [16] | `prop-3-5` → `w16-thm1`; `prop-3-5` → `w16-thm2` |
| P3.5 | P3.4 | `prop-3-5` → `prop-3-4` |
| P5.3 | C4a | `prop-5-3` → `step-5-4` → `w3-currents` |
| P5.3 | C4.1c | `prop-5-3` → `step-5-4` → `def-lg`; `prop-5-3` → `step-5-9` → `def-c-nu` |
| P5.3 | L4.1 | `prop-5-3` → `lem-4-1` |
| P5.3 | L4.2 | `prop-5-3` → `step-5-7` → `lem-4-2` |
| P5.3 | P4.3 | `prop-5-3` → `prop-4-3` |
| P5.3 | L5.1 | `prop-5-3` → `step-5-6` → `lem-5-1` |
| P5.3 | L5.2 | `prop-5-3` → `step-5-8` → `step-5-3` → `lem-5-2` |
| P5.3 | C5a | `prop-5-3` → `step-5-8` → `step-5-3` |
| P5.3 | C2.1b | `prop-5-3` → `step-2-1` |

Every immediate dependency of the ledger is present. Seven are realized through a step node of the same claim rather than a direct edge: the closed-graph half of T1.2 → C2.1b (through `step-bn-closed`), and P5.3 → C4a, C4.1c, L4.2, L5.1, L5.2, C5a (through `step-5-4` … `step-5-9`).

### E.2 The dependency graph of the ledger

| Line of the graph | Realized by |
|---|---|
| [2] BLP Cor 4.2 ──► L3.1 | `lem-3-1` → `w2-cor42` |
| L3.1 ──► C3.2 | `cor-3-2` → `lem-3-1` |
| C3.2, [11], [1], [6], [16] ──► P3.5 | `prop-3-5` → `cor-3-2`; `prop-3-5` → `w11-thm11`; `prop-3-5` → `w1-bumpy`; `prop-3-5` → `w6-thmA`; `prop-3-5` → `w6-accum`; `prop-3-5` → `w6-homoclinic`; `prop-3-5` → `w16-thm1`; `prop-3-5` → `w16-thm2` |
| [15]/Hörmander ──► L3.3 ──► P3.4 ──► P3.5 | `lem-3-3` → `w15-b2`; `lem-3-3` → `w15-wf`; `prop-3-4` → `lem-3-3`; `prop-3-5` → `prop-3-4` |
| P3.5 ──► T1.2 ──► T1.1 | `thm-1-2` → `prop-3-5`; `thm-1-1` → `thm-1-2` |
| [3] Bonahon ──► §4 currents | `def-current` → `w3-currents`; `step-4-1` → `w3-currents` |
| no-conj-pt geometry ([5],[13]) ──► L4.1, L4.2, P4.3 | `step-lines` → `w5-cor25`; `step-lines` → `w5-prop26`; `step-lines` → `w13-a1`; `lem-4-1` → `step-lines`; `lem-4-2` → `step-lines`; `prop-4-3` → `step-4-10` → `step-lines` |
| §4 currents ──► L4.1, L4.2, P4.3 | `lem-4-1` → `def-c-nu` → `def-current`; `lem-4-2` → `def-lg` → `def-c-nu`; `prop-4-3` → `def-c-nu` |
| L4.1, L4.2, P4.3 ──► P5.3 | `prop-5-3` → `lem-4-1`; `prop-5-3` → `step-5-7` → `lem-4-2`; `prop-5-3` → `prop-4-3` |
| L5.1 ──► L5.2 ──► (5.3) ──► P5.3 | `lem-5-2` → `lem-5-1`; `step-5-3` → `lem-5-2`; `prop-5-3` → `step-5-8` → `step-5-3` |
| P5.3 ──► T1.3 ──► T1.1 | `thm-1-3` → `prop-5-3`; `thm-1-1` → `thm-1-3` |
| [9] Hopf ──► §6 (χ ≥ 0) ──► T1.1 | `step-hopf-empty` → `w9-hopf`; `thm-1-1` → `step-hopf-empty` |
| [11] Li–Staffa ──► T1.1 | `thm-1-1` → `w11-thm11` |
| [2] BLP Lemma 5.2 ──► C6.1 | `cor-6-1` → `w2-lem52` |

### E.3 The minimal dependency sets

| Node | References reachable | Ledger | Difference |
|---|---|---|---|
| `thm-1-2` | [1], [2], [6], [8], [11], [15], [16] | [2], [11], [1], [6], [15], [16] | [8] only through the remark `def-u` → `w8-sec23` (E.5) |
| `thm-1-3` | [3], [5], [9], [13] | [3], classical geometry ([5], [13]) | [9] through `step-hopf-empty`, for the vacuous case $\chi(M)\ge0$ only |
| `thm-1-1` | [1], [2], [3], [5], [6], [8], [9], [11], [13], [15], [16] | T1.2, T1.3, [11], [9] | none beyond the two rows above, [11] and [9] |
| `cor-6-1` | [2] | [2, Lemma 5.2] only | none |
| `t11-sphere` | [1], [2], [3], [5], [6], [8], [9], [11], [13], [15], [16] | "C6.1 and [11] alone (no use of P3.5, of T1.3, or of [9])" | none |

Theorem 1.2 and Theorem 1.3 are logically independent in the ledger; in `data.json` neither reaches the other, nor the other's key proposition. `build_data.py` refuses circular dependencies.

### E.4 Edges that were missing

The route of Theorem 1.1 on $S^2$ and $\mathbb{RP}^2$ through Corollary 6.1 and [11] alone was not in the network. It is the node `t11-sphere`, with edges to `cor-6-1` and `w11-thm11`, not an edge out of `thm-1-1`: the draft's own proof of Theorem 1.1 (§6) goes through Theorem 1.2 on all of $\mathcal C$ and does not use it. No other dependency of the ledger is missing.

### E.5 Edges that are not dependencies in the ledger

- `def-u` → `w8-sec23`: The draft only remarks that the construction "also appears in [8, Section 2.3]". This edge is what makes [8] reachable from `thm-1-2`.
- `rem-6-2` → `prop-4-3`: Remark 6.2 mentions Proposition 4.3; nothing in it is deduced from the proposition.
- All other edges are finer than the ledger and consistent with it: a statement naming a definition, a proof using one of its own steps, a preliminary, a standard fact or a quoted source.

## F. Findings and repairs → nodes

| Finding | Class | Concerns | Repair |
|---|---|---|---|
| `G1` | gap | `prop-3-5`, `w6-homoclinic` | R1 |
| `E1` | error | `w12-finsler` | R6 |
| `M1` | omission | `def-u` | R3 |
| `M2` | omission | `lem-3-1`, `step-3-1`, `def-modes` | R3 |
| `M3` | omission | `lem-3-3`, `step-3-3` | R2 |
| `M4` | omission | `prop-3-4`, `std-stable` | R2 |
| `M5` | omission | `step-lines` | R4 |
| `M6` | omission | `lem-4-1` | R4 |
| `M7` | omission | `prop-4-3`, `step-4-10`, `step-4-11`, `def-current` | R5 |
| `M8` | omission | `step-no-focal`, `w7-spec` | R8 |
| `M9` | omission | `lem-5-2` | none |
| `M10` | omission | `step-5-3`, `step-5-6`, `prop-5-3`, `step-2-1` | none |
| `M11` | omission | `prop-3-5`, `w6-homoclinic`, `step-double-cover` | R1 |

G1 concerns only the branch of the proof of Proposition 3.5 in which the continued orbit is hyperbolic. It reaches `thm-1-2` and `thm-1-1` by inheritance of status; it does not reach `thm-1-3`, `cor-6-1` or `t11-sphere`. M9 and M10 are covered by no item of the repair plan.

| Repair | Priority | Concerns | Versions beside the text (source/repair.py) | State |
|---|---|---|---|---|
| `R1` | 1 | `G1`, `M11`, `prop-3-5`, `w6-thmA`, `w6-accum`, `w6-homoclinic`, `w1-bumpy` | `prop-3-5`, `w1-bumpy`, `w6-thmA`, `w6-accum`, `w6-homoclinic`, `r1-generic`, `r1-elliptic`, `r1-homoclinic` | carried out; awaiting re-audit |
| `R2` | 2 | `M3`, `M4`, `lem-3-3`, `step-3-3`, `prop-3-4`, `w15-wf`, `w15-b2`, `w15-d2`, `std-stable` | `lem-3-3`, `prop-3-4` | carried out; awaiting re-audit |
| `R3` | 2 | `M1`, `M2`, `lem-3-1`, `step-3-1`, `def-modes`, `def-u` | `lem-3-1`, `def-modes`, `def-u` | carried out; awaiting re-audit |
| `R4` | 2 | `M5`, `M6`, `step-lines`, `lem-4-1`, `w13-a1` | `lem-4-1`, `step-lines` | carried out; awaiting re-audit |
| `R5` | 2 | `M7`, `prop-4-3`, `step-4-10`, `step-4-11`, `def-current` | `prop-4-3` | carried out; awaiting re-audit |
| `R6` | 3 | `E1`, `w12-finsler` | `w12-finsler` | carried out; awaiting re-audit |
| `R7` | 3 | `w8-thm11` | `w8-thm11` | carried out; awaiting re-audit |
| `R8` | 3 | `M8`, `step-no-focal`, `w7-spec` | `step-no-focal` | carried out; awaiting re-audit |
| `R9` | 3 | `w6`, `w11`, `w13`, `w15`, `w3`, `w3-currents`, `step-4-1` | `w3`, `w6`, `w11`, `w13`, `w15` | carried out; awaiting re-audit |

**Ledger statuses after the re-audit.** The re-audit has not been written; every status is the ledger's.

## G. Statistics

**Ledger ids by status** (48 ids): `VERIFIED` 40, `GAP` 4, `ERROR` 1, `NOT CHECKED` 3.

**Ledger ids by relation:** one-to-one 32, one-to-many 16, no node 0. Shared nodes: `thm-1-1` (T1.1, C6b), `thm-1-2` (T1.2, T1.2-proof), `thm-1-3` (T1.3, T1.3-proof), `cor-6-1` (I-f, C6.1), `step-conj-open` (C2.1a, C2.1c), `step-double-cover` (L3.1, C6.1), `step-weak-limit` (C3.2, T1.2-proof), `def-c-nu` (C4.1b, C4.1c).

**Nodes by status** (169 nodes):

| Kind | `VERIFIED` | `GAP` | `ERROR` | `NOT CHECKED` | no ledger entry | total |
|---|---|---|---|---|---|---|
| theorem | 1 | 2 | 0 | 0 | 0 | 3 |
| proposition | 3 | 1 | 0 | 0 | 0 | 4 |
| lemma | 6 | 0 | 0 | 0 | 0 | 6 |
| corollary | 2 | 0 | 0 | 0 | 0 | 2 |
| remark | 1 | 0 | 0 | 0 | 0 | 1 |
| definition | 7 | 0 | 0 | 0 | 10 | 17 |
| step | 25 | 0 | 0 | 2 | 1 | 28 |
| cited | 13 | 1 | 1 | 2 | 12 | 29 |
| standard | 1 | 0 | 0 | 0 | 14 | 15 |
| work | 0 | 0 | 0 | 0 | 29 | 29 |
| finding | 0 | 0 | 0 | 0 | 13 | 13 |
| repair | 0 | 0 | 0 | 0 | 9 | 9 |
| example | 0 | 0 | 0 | 0 | 13 | 13 |
| **all** | **59** | **4** | **1** | **4** | **101** | **169** |

- `GAP`: `thm-1-1`, `thm-1-2`, `prop-3-5`, `w6-homoclinic`.
- `ERROR`: `w12-finsler`.
- `NOT CHECKED`: `w1-bumpy`, `w9-hopf`, `step-hopf-empty`, `step-no-focal`.

**Items without a counterpart.**

- Ledger ids with no node: 0.
- Ledger content without an id and without a node: 0 (the two sub-cases of T1.1 and the eleven tests of Phase III are nodes, section B).
- Nodes with no ledger entry: 96, each explained in section D.
