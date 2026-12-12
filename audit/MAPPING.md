# MAPPING.md — ledger claims ↔ network nodes

This file maps every claim id of `audit/CLAIM_LEDGER.md` (audit date 2026-12-11) to node ids of `source/data.json`, and every node of `source/data.json` back to the ledger.

**State.** First version. It describes `data.json` as handed over (commit `7bc1d3e`, 116 nodes), before any audit data is written into it. Sections F and G say what the comparison requires to be added; when that is done this file is brought up to date and the statistics in section H are recomputed.

**How it was made.** The correspondence was decided by hand, reading each ledger entry against the statement and proof of each node and against the draft (`paper/draft.pdf`). The tables and all counts were then assembled by a script that parses `CLAIM_LEDGER.md`, `DEPENDENCIES.md` and `data.json`: every ledger id and every node id appears, each status is the ledger's own text, and every edge path quoted in section E exists in `data.json`.

## Conventions

**Role of a node in a ledger entry.**

- `claim` — the node's statement is the ledger claim, or a named fragment of it.
- `proof` — the node's proof field is what the entry audits. Three entries audit the proof of a theorem rather than a statement: T1.2-proof, T1.3-proof and C6b.
- `step` — a step of the manuscript's own argument which the extraction made into a node of its own; the ledger audits it inside this entry.
- `input` — the entry names the node as something the claim uses (a quoted source, a standard fact, a definition) and does not audit it as part of the claim.

**Relation.** Counted over the nodes with role `claim`, `proof` or `step`: *one-to-one* (one node), *one-to-many* (several nodes), *no node*. A node that carries more than one ledger id is marked *shared* (many-to-one).

**Status of a node.** A node takes the status of the ledger entry it carries as `claim`, `proof` or `step`, copied verbatim. The role `input` transfers no status. Two nodes carry entries with different statuses (`thm-1-1`: T1.1 and C6b; `thm-1-2`: T1.2 and T1.2-proof); there the entry about the node's statement decides and both are recorded. A node that carries no entry has no ledger status (shown as —); section D lists these nodes with what the ledger or `DEPENDENCIES.md` says about them. `DEPENDENCIES.md` uses its own words (CHECKED, NOT CHECKED) for references; these are quoted as such and are never turned into a ledger status.

References `[n]` follow the bibliography of the draft; G1, E1, M1–M11 are the findings of `AUDIT.md` §7; R1–R9 are the items of `REPAIR_PLAN.md`.

## A. Ledger → nodes

One line per ledger id, in the order of the ledger (48 ids).

| Ledger id | Status (ledger text) | Relation | Nodes carrying the entry | Nodes named as input | Note |
|---|---|---|---|---|---|
| T1.1 | `GAP` — inherited from T1.2 (gap G1) on the part of $\mathcal C$ with $\chi(M)\le0$; the assembly itself (C6b) is reconstructed. Also uses C6a ([9], original not opened). | one-to-one; shared: `thm-1-1` | `thm-1-1` (claim) | — | The two sub-cases that the ledger marks `VERIFIED` have no node: section B.1. |
| T1.2 | `GAP` (inherited from P3.5, gap G1). Everything else in the chain is reconstructed. | one-to-one; shared: `thm-1-2` | `thm-1-2` (claim) | — |  |
| T1.3 | `VERIFIED` for $\chi(M)<0$, the only non-vacuous case. | one-to-one; shared: `thm-1-3` | `thm-1-3` (claim) | — | For $\chi(M)\ge0$ the statement is vacuous by C6a (`step-hopf-empty`). |
| I-a | `VERIFIED` | one-to-many | `w11-thm11` (claim: [11, Theorem 1.1]); `w12-thm14` (claim: [12, Theorem 1.4]) | `rem-relation` (its sentence in the paragraph) | The attribution is made on p. 1 of the draft and again in §1.1. |
| I-b | `VERIFIED` | one-to-one | `w10-thm` (claim) | `rem-relation` (its sentence in the paragraph) | The qualifier "not within Riemannian metrics" is only in the paragraph node `rem-relation`. |
| I-c | `ERROR` (attribution) | one-to-one | `w12-finsler` (claim) | `rem-relation` (its sentence in the paragraph) | Finding E1. The node states the attribution as a fact of [12]. |
| I-d | `VERIFIED` | one-to-one | `w4-question` (claim) | `rem-relation` (its sentence in the paragraph) |  |
| I-e | `VERIFIED` | one-to-one | `w14-question` (claim) | `rem-relation` (its sentence in the paragraph) |  |
| I-f | `VERIFIED` | one-to-one; shared: `cor-6-1` | `cor-6-1` (claim: the ledger writes "= C6.1") | `w2-lem52` ([2, Lemma 5.2]); `rem-relation` (its sentence in the paragraph) |  |
| I-g | `NOT CHECKED` | no node | — | `w7-spec` ("cited items exist"); `rem-relation` (the claim is one clause of the paragraph, and nowhere else) | **No node states this claim** (for a metric without focal points, individual periodic measures approximate Liouville). A node has to be added. Findings M8; repair R8. |
| I-h | `VERIFIED` | one-to-one | `w8-thm11` (claim) | `rem-relation` (its sentence in the paragraph) |  |
| C2.1a | `VERIFIED`. | one-to-many; shared: `step-conj-open` | `step-co-dense` (claim: $\mathcal C\cup\mathcal O$ open and dense, $\partial\mathcal N$ nowhere dense); `step-conj-open` (claim: fragment: $\mathcal C$ open, $\mathcal N$ closed) | — |  |
| C2.1b | `VERIFIED`. | one-to-many | `step-2-1` (claim: closed-graph property (2.1)); `def-p` (claim: fragment: $\mathcal P_g$ is compact) | `def-y` (the radial identification with $Y$) | The ledger adds that (2.1) works verbatim for finite measures of bounded mass (finding M10). |
| C2.1c | `VERIFIED`. | one-to-many; shared: `step-conj-open` | `step-conj-open` (claim: index characterization; openness and invariance); `def-index` (claim: fragment: a parallel unit normal exists regardless of orientability) | `std-morse-index` ("conversely Morse index theorem") |  |
| C2.1d | `VERIFIED`. | one-to-one | `step-2-3` (claim) | — |  |
| C2.2a | `VERIFIED`. | one-to-one | `def-fourier` (claim: (2.4)) | `w2-fourier` ("Matches [2, §2]") |  |
| C2.2b | `VERIFIED`. | one-to-one | `w2-cor42` (claim) | — |  |
| C2.2c | `VERIFIED`. | one-to-one | `def-modes` (claim: the properties stated with (2.5)) | — | The ledger notes that the frame dependence of $a_k$ is left implicit (finding M2). |
| C2.2d | `VERIFIED`. | one-to-one | `def-u` (claim) | — | The ledger notes that the manuscript names only the $k=1$ endpoint equation (finding M1). |
| C2.3a | `NOT CHECKED` (source not accessible; standard statement). | one-to-one | `w1-bumpy` (claim) | — |  |
| C2.3b | `VERIFIED` (as a statement of the source; the underlying reference was not opened). | one-to-one | `w6-thmA` (claim) | — | The node is labelled "[6] Theorem A"; the ledger places this statement in the Introduction of [6], attributed there to Contreras–Paternain. |
| C2.3c | `VERIFIED`. | one-to-one | `w6-accum` (claim) | — |  |
| C2.3d | `GAP` (as used at finite regularity); `VERIFIED` for smooth Kupka–Smale metrics would require only the missing regularity statement. | one-to-one | `w6-homoclinic` (claim) | — | Finding G1. Transversality is Kupka–Smale condition (ii), not part of Theorem A (finding M11). |
| C2.3e | `VERIFIED`. | one-to-many | `w15-b2` (claim: bounded-sequence criterion); `w15-wf` (claim: covariance, microlocal ellipticity, empty $\mathrm{WF}_A$ ⇒ analytic) | — |  |
| C2.3f | `VERIFIED`. | one-to-one | `w15-d2` (claim) | — |  |
| L3.1 | `VERIFIED`. | one-to-many; shared: `step-double-cover` | `lem-3-1` (claim); `step-3-1` (step: reconstruction step 2: (3.1)); `step-double-cover` (step: reconstruction step 4: the nonorientable case) | `std-herglotz` (step 2: Abel means); `std-structure` (step 3: $[X,[X,V]]=-KV$) |  |
| C3.2 | `VERIFIED`. | one-to-many; shared: `step-weak-limit` | `cor-3-2` (claim); `step-weak-limit` (step: "any weak limit lies in $\mathcal P_g$") | `def-cumul` ("symmetrized cumulative measures") |  |
| L3.3 | `VERIFIED`. | one-to-many | `lem-3-3` (claim); `step-3-3` (step: reconstruction steps 1–2: (3.3) and the cutoffs) | `std-structure` (step 5); `std-sturm` (step 5) |  |
| P3.4 | `VERIFIED`. | one-to-one | `prop-3-4` (claim) | `std-stable` ("analytic stable-manifold theorem — uncited but standard"); `std-identity` (accumulating zeros) |  |
| P3.5 | `GAP` (G1). No other defect found. | one-to-one | `prop-3-5` (claim) | `w11-thm11` (Dep. [11]); `w16-thm1` (Dep. [16]); `w16-thm2` (Dep. [16]); `step-double-cover` (the nonorientable bullet, marked ✔); `std-ift` (persistence bullets, marked ✔) | Finding G1 touches only the branch in which the continued orbit is hyperbolic. |
| T1.2-proof | `VERIFIED` given P3.5. | one-to-many; shared: `thm-1-2`, `step-weak-limit` | `thm-1-2` (proof); `step-bn-closed` (claim: fragment: $B_n$ is closed); `step-weak-limit` (step: "weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$") | `std-prokhorov` ("compactness of $\mathrm{Prob}(Y)$"); `def-y` ("weak continuity of $g\mapsto m_g$"); `def-cumul` ((3.4)) |  |
| C4a | `VERIFIED` (the facts, at statement level). The locator "[3, Propositions 2–3]" itself is unconfirmed. | one-to-one | `w3-currents` (claim) | `def-current` (restates the continuity of $i$) | Facts read in Bonahon 1986, Props 4.4 and 4.5 (English translation); the locator "[3, Propositions 2–3]" is unconfirmed. |
| C4b | `VERIFIED`. | one-to-one | `step-4-1` (claim) | — |  |
| C4.1a | `VERIFIED`. | one-to-one | `step-lines` (claim) | `w5-cor25` ("Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed"); `w5-prop26` (same sentence); `w13-a1` (same sentence); `std-morse-lemma` ("+ Morse lemma") |  |
| C4.1b | `VERIFIED`. | one-to-one; shared: `def-c-nu` | `def-c-nu` (claim) | — |  |
| C4.1c | `VERIFIED`. | one-to-many; shared: `def-c-nu` | `def-lg` (claim: (4.2), (4.5), $C_g=\tfrac2\pi\times$ customary); `step-crofton` (claim: (4.3), (4.4)); `def-c-nu` (claim: fragment: $C_g(\nu_\gamma)=c$) | `w5-liouville` ("Consistent with … [5, Def. 4.2, Prop. 4.4]") |  |
| L4.1 | `VERIFIED`. | one-to-many | `lem-4-1` (claim); `step-4-6` (step: formula (4.6)) | — |  |
| L4.2 | `VERIFIED`. | one-to-one | `lem-4-2` (claim) | — |  |
| P4.3 | `VERIFIED` (the only external input is that $i$ on currents is the mass of linked pairs modulo the group — definition — and classical geometry C4.1a). | one-to-many | `prop-4-3` (claim); `step-4-10` (step: reconstruction steps 1–2: (4.10)); `step-4-11` (step: steps 3–4: (4.11) and its limit); `step-4-13` (step: step 5: (4.13)); `std-sin` (step: step 5: (4.12)) | `def-current` ("$i$ on currents is the mass of linked pairs modulo the group — definition"); `std-measure` (Fatou; Lebesgue differentiation) | `std-sin` is the manuscript's numbered equation (4.12); the extraction filed it under standard facts. |
| L5.1 | `VERIFIED`. | one-to-one | `lem-5-1` (claim) | — |  |
| L5.2 | `VERIFIED`. | one-to-one | `lem-5-2` (claim) | — |  |
| C5a | `VERIFIED`. | one-to-one | `step-5-3` (claim) | `std-variation` ("envelope formula") |  |
| P5.3 | `VERIFIED`. | one-to-many | `prop-5-3` (claim); `step-5-4` (step: (5.4)–(5.5)); `step-5-6` (step: (5.6)); `step-5-7` (step: (5.7)); `step-5-8` (step: (5.8)); `step-5-9` (step: (5.9)) | — |  |
| T1.3-proof | `VERIFIED`. | one-to-one; shared: `thm-1-3` | `thm-1-3` (proof) | `def-ek` (the sets $E_k$); `std-ift` ("nondegenerate continuation") |  |
| C6a | `NOT CHECKED` (original paper [9] not opened; the statement itself is confirmed as above). | one-to-many | `w9-hopf` (claim: Hopf's theorem); `step-hopf-empty` (claim: the deductions for $\chi>0$ and $\chi=0$) | `std-conformal` ("$K_{e^{2u}g}=-e^{-2u}\Delta u$") | The ledger calls the deductions correct; the status is `NOT CHECKED` because the original of [9] was not opened. |
| C6b | `VERIFIED` (as a deduction from T1.2, T1.3, [11], C6a). | one-to-many; shared: `thm-1-1` | `thm-1-1` (proof); `step-indiv-cum` (claim: fragment: individual ⇒ cumulative) | `step-co-dense` ("$\partial\mathcal N$ is nowhere dense"); `std-baire` ("the Baire space $\mathrm{Met}^\infty(M)$"); `def-liouville` ("Full support of $\Lambda_g$"); `w11-thm11` ("Li–Staffa residual set") |  |
| C6.1 | `VERIFIED`. | one-to-many; shared: `cor-6-1`, `step-double-cover` | `cor-6-1` (claim); `step-double-cover` (step: "$\mathbb{RP}^2$ by equal-weight lift") | `w2-lem52` ("Source [2, Lemma 5.2] confirmed") |  |
| R6.2 | `VERIFIED` (trivial). | one-to-one | `rem-6-2` (claim) | — |  |

Remarks.

1. **C2.3b, C2.3c, C6a, C6b.** All four have nodes. The extraction had already split the paragraph of §2.3 on [6] into three nodes, so C2.3b is `w6-thmA` and C2.3c is `w6-accum`; what is wrong is the label of `w6-thmA` (section G). C6a is split over `w9-hopf` (Hopf's theorem) and `step-hopf-empty` (the deductions). C6b is the proof field of `thm-1-1` together with `step-indiv-cum`.
2. **The claims of §1.1.** I-a to I-e and I-h are attributions; each attributed statement is a `cited` node, and that node carries the entry. I-f is Corollary 6.1. I-g has no node. In addition all eight are paraphrased inside the single paragraph node `rem-relation`, which therefore holds claims with three different statuses and has none of its own.
3. **Entries on proofs.** T1.2-proof, T1.3-proof and C6b have no node of their own and need none: each is the proof field of a theorem node, which carries it with role `proof` next to the entry on its statement.
4. **Sources.** A quoted source carries a status only when the ledger has an entry for the quotation itself (C2.2b, C2.3a–f, C4a, C6a, I-a to I-e, I-h). Where an entry on one of the manuscript's own claims says that its sources were confirmed (C4.1a, C4.1c, C2.2a, C6.1), the source nodes are listed as `input` and the confirmation is quoted in section D.

## B. Ledger content that has no id

### B.1 Sub-cases of T1.1

The entry T1.1 marks two sub-cases `VERIFIED` ("Sub-cases with no open item"); `AUDIT.md` §1.1 and §9.1 repeat them. Neither has a node.

| Sub-case | Ledger status | Nodes on the route | In data.json |
|---|---|---|---|
| $M=S^2$ and $M=\mathbb{RP}^2$: "the theorem follows from C6.1 and [11] alone (no use of P3.5, of T1.3, or of [9])" | `VERIFIED` | `cor-6-1`, `w11-thm11` | no node; `thm-1-1` has no path to `cor-6-1` (section E) |
| $\chi(M)<0$, metrics in the residual subset of $\mathcal O$: "by T1.3" | `VERIFIED` | `thm-1-3`, `step-indiv-cum` | no node of its own; the route is the "On $\mathcal O$" paragraph of the proof of `thm-1-1` |

### B.2 Counterexample tests (Phase III)

The ledger table "Counterexample tests carried out" has eleven rows; `AUDIT.md` §4 describes the same tests. None is a node. They become Example nodes attached to the nodes in the third column.

| Test (ledger wording) | Ledger targets | Target nodes | Scripts whose header names the test |
|---|---|---|---|
| Round $S^2$ | C6.1, L3.1, L3.3 | `cor-6-1`, `lem-3-1`, `lem-3-3` | — |
| Sphere of revolution | C6.1 | `cor-6-1` | — |
| Flat torus | T1.2 (outside $\mathcal C$), P4.3 | `thm-1-2`, `prop-4-3`, `rem-6-2` | `blind-review-B/check_torus.py` |
| Torus of revolution (in $\mathcal C$, analytic) | L3.1, C2.2b, L3.3, P3.4, T1.2 | `lem-3-1`, `w2-cor42`, `lem-3-3`, `prop-3-4`, `thm-1-2` | `first-pass/torus_rev.py` |
| Torus of revolution, closed form | L3.1, T1.2 | `lem-3-1`, `thm-1-2` | `blind-review-A/s2_torus_rev.py` (checks i–iv) |
| Liouville tori (not re-derived by the auditor) | T1.2 | `thm-1-2` | `blind-review-A/s2_torus_rev.py` (check v) |
| Drop flip-invariance | T1.2, L3.1 | `thm-1-2`, `lem-3-1` | — |
| Drop constancy of the base density | L3.1 | `lem-3-1` | — |
| Hyperbolic surfaces | T1.2-type uniqueness, P4.3 | `prop-4-3`, `w8-thm11` | — |
| Atomic fibre measures | (4.13) | `step-4-13` | `first-pass/sanity.py` (b); `blind-review-B/check_fourier.py` |
| Inverse-hyperbolic orbit; one-sided geodesics; iterates | P3.4, L5.2, C4b | `prop-3-4`, `lem-5-2`, `step-4-1` | — |

The eleven scripts of `audit/scripts/`, by what their own header or comments say they check:

| Script | Checks | Nodes |
|---|---|---|
| `first-pass/sanity.py` | (a) the series (4.12); (b) (4.13) with atoms; (c) the Crofton constants $2/\pi$; (d) the Abel limit against the cotangent formula of (3.1); (e) the Jacobi equation from the Lie brackets | `std-sin`, `step-4-13`, `step-crofton`, `step-3-1`, `std-structure` |
| `first-pass/torus_rev.py` | torus of revolution: a bounded $\sigma\ne0$ with vanishing fibre means, free on the non-conjugate range and forced by an Abel equation on the conjugate range | `lem-3-1`, `thm-1-2` |
| `blind-review-A/s1_structure.py` | symbolic, in isothermal coordinates: structure equations; $X=\eta_++\eta_-$; the formula for $\eta_-$; cotangent transport and the Jacobi equation | `def-fourier`, `std-structure` |
| `blind-review-A/s2_torus_rev.py` | torus of revolution, $\rho_a$: (i) fibre average 1; (ii) Fourier coefficients against the Herglotz function; (iii) (3.1) in the gap; (iv) conjugate points as a function of the Clairaut integral; (v) a Liouville-torus family | `lem-3-1`, `step-3-1`, `thm-1-2` |
| `blind-review-A/s3_herglotz_atoms.py` | (3.1) for a singular conditional measure (atoms and an absolutely continuous part) with a gap | `step-3-1`, `std-herglotz` |
| `blind-review-B/check_crofton.py` | hyperbolic plane and Euclidean plane: Liouville measure of the vectors whose forward $s$-segment crosses a fixed $s$-segment, predicted $2s^2/\pi$ | `step-crofton`, `step-4-10` |
| `blind-review-B/check_crofton_curve.py` | Crofton formula along a non-geodesic curve, as used in Lemma 4.2 | `lem-4-2` |
| `blind-review-B/check_fermi.py` | symbolic: curvature of $e^{2\varepsilon f}g$ in Fermi coordinates, as used in Lemma 5.2 | `lem-5-2` |
| `blind-review-B/check_fourier.py` | (4.12); (4.13) for random atomic measures | `std-sin`, `step-4-13` |
| `blind-review-B/check_kernel.py` | the mollified count $I_\varepsilon$ at a transverse crossing, as used for (4.11) | `step-4-11` |
| `blind-review-B/check_torus.py` | flat torus with atomic fibre measures: the pair count $P_s$ against $s^2A\sum w_iw_j\lvert\sin(\theta_i-\theta_j)\rvert$ | `step-4-10`, `prop-4-3`, `rem-6-2` |

The scripts have not been run for this version of the file; the columns above come from reading them. Each is run once and its output is summarized in the Example node it belongs to.

### B.3 Second pass

The table "Second pass" of the ledger records, per claim, the first-pass verdict, the blind review and the final status. It adds no claim; its content is recorded with the entries it concerns. The disagreements are itemized in `AUDIT.md` §8.3.

## C. Nodes → ledger

All 116 nodes of `data.json`, in the order of `source/build_data.py`. "Carries" lists the ledger entries the node carries with their role; "named in" lists the entries that name it as an input.

### C.1 Nodes of §1–§6 (58)

| Node | Kind | Where | Carries | Named in | Status |
|---|---|---|---|---|---|
| `def-g1` | definition | p. 1 | — | — | — |
| `def-liouville` | definition | p. 1, (1.1) | — | C6b | — |
| `def-equidist` | definition | p. 1, (1.2) | — | — | — |
| `thm-1-1` | theorem | p. 1; proved p. 13 | T1.1 (claim); C6b (proof) | — | `GAP` |
| `rem-relation` | remark | p. 2 | — | I-a, I-b, I-c, I-d, I-e, I-f, I-g, I-h | — |
| `def-nco` | definition | p. 2, (1.3) | — | — | — |
| `def-flow` | definition | p. 2 | — | — | — |
| `def-p` | definition | p. 2, (1.4) | C2.1b (claim: fragment: $\mathcal P_g$ is compact) | — | `VERIFIED` |
| `thm-1-2` | theorem | p. 2; proved p. 7 | T1.2 (claim); T1.2-proof (proof) | — | `GAP` |
| `def-orbit` | definition | p. 2, (1.5) | — | — | — |
| `thm-1-3` | theorem | p. 2; proved p. 12 ($\chi<0$) and p. 13 ($\chi\ge0$) | T1.3 (claim); T1.3-proof (proof) | — | `VERIFIED` |
| `def-y` | definition | p. 3, §2.1 | — | C2.1b, T1.2-proof | — |
| `step-2-1` | step | p. 3, (2.1) | C2.1b (claim: closed-graph property (2.1)) | — | `VERIFIED` |
| `def-index` | definition | p. 3, (2.2) | C2.1c (claim: fragment: a parallel unit normal exists regardless of orientability) | — | `VERIFIED` |
| `step-conj-open` | step | p. 3 | C2.1a (claim: fragment: $\mathcal C$ open, $\mathcal N$ closed); C2.1c (claim: index characterization; openness and invariance) | — | `VERIFIED` |
| `step-2-3` | step | p. 3, (2.3) | C2.1d (claim) | — | `VERIFIED` |
| `step-co-dense` | step | p. 2 and p. 13 | C2.1a (claim: $\mathcal C\cup\mathcal O$ open and dense, $\partial\mathcal N$ nowhere dense) | C6b | `VERIFIED` |
| `def-fourier` | definition | p. 3, (2.4) | C2.2a (claim: (2.4)) | — | `VERIFIED` |
| `def-modes` | definition | p. 4, (2.5) | C2.2c (claim: the properties stated with (2.5)) | — | `VERIFIED` |
| `def-u` | definition | p. 4, (2.6)–(2.7) | C2.2d (claim) | — | `VERIFIED` |
| `step-3-1` | step | p. 4–5, (3.1) | L3.1 (step: reconstruction step 2: (3.1)) | — | `VERIFIED` |
| `step-double-cover` | step | p. 5, p. 6–7, p. 7 | L3.1 (step: reconstruction step 4: the nonorientable case); C6.1 (step: "$\mathbb{RP}^2$ by equal-weight lift") | P3.5 | `VERIFIED` |
| `lem-3-1` | lemma | p. 4–5 | L3.1 (claim) | — | `VERIFIED` |
| `def-cumul` | definition | p. 7, (3.4) | — | C3.2, T1.2-proof | — |
| `step-weak-limit` | step | p. 5 and p. 7 | C3.2 (step: "any weak limit lies in $\mathcal P_g$"); T1.2-proof (step: "weak limits of the cumulative symmetrized measures (3.4) lie in $\mathcal P_g$") | — | `VERIFIED` |
| `cor-3-2` | corollary | p. 5 | C3.2 (claim) | — | `VERIFIED` |
| `step-3-3` | step | p. 5, (3.3) | L3.3 (step: reconstruction steps 1–2: (3.3) and the cutoffs) | — | `VERIFIED` |
| `lem-3-3` | lemma | p. 5–6 | L3.3 (claim) | — | `VERIFIED` |
| `prop-3-4` | proposition | p. 6 | P3.4 (claim) | — | `VERIFIED` |
| `prop-3-5` | proposition | p. 6–7 | P3.5 (claim) | — | `GAP` |
| `step-bn-closed` | step | p. 7 | T1.2-proof (claim: fragment: $B_n$ is closed) | — | `VERIFIED` |
| `def-current` | definition | p. 7 | — | C4a, P4.3 | — |
| `step-4-1` | step | p. 7, (4.1) | C4b (claim) | — | `VERIFIED` |
| `step-lines` | step | p. 8 | C4.1a (claim) | — | `VERIFIED` |
| `def-c-nu` | definition | p. 8 | C4.1b (claim); C4.1c (claim: fragment: $C_g(\nu_\gamma)=c$) | — | `VERIFIED` |
| `def-lg` | definition | p. 8, (4.2), (4.5) | C4.1c (claim: (4.2), (4.5), $C_g=\tfrac2\pi\times$ customary) | — | `VERIFIED` |
| `step-crofton` | step | p. 8, (4.3)–(4.4) | C4.1c (claim: (4.3), (4.4)) | — | `VERIFIED` |
| `step-4-6` | step | p. 9, (4.6) | L4.1 (step: formula (4.6)) | — | `VERIFIED` |
| `lem-4-1` | lemma | p. 8–9 | L4.1 (claim) | — | `VERIFIED` |
| `lem-4-2` | lemma | p. 9 | L4.2 (claim) | — | `VERIFIED` |
| `step-4-10` | step | p. 9, (4.10) | P4.3 (step: reconstruction steps 1–2: (4.10)) | — | `VERIFIED` |
| `step-4-11` | step | p. 10, (4.11) | P4.3 (step: steps 3–4: (4.11) and its limit) | — | `VERIFIED` |
| `step-4-13` | step | p. 10, (4.13) | P4.3 (step: step 5: (4.13)) | — | `VERIFIED` |
| `prop-4-3` | proposition | p. 9–10 | P4.3 (claim) | — | `VERIFIED` |
| `lem-5-1` | lemma | p. 10 | L5.1 (claim) | — | `VERIFIED` |
| `lem-5-2` | lemma | p. 11 | L5.2 (claim) | — | `VERIFIED` |
| `step-5-3` | step | p. 11, (5.2)–(5.3) | C5a (claim) | — | `VERIFIED` |
| `step-5-4` | step | p. 11, (5.4)–(5.5) | P5.3 (step: (5.4)–(5.5)) | — | `VERIFIED` |
| `step-5-6` | step | p. 12, (5.6) | P5.3 (step: (5.6)) | — | `VERIFIED` |
| `step-5-7` | step | p. 12, (5.7) | P5.3 (step: (5.7)) | — | `VERIFIED` |
| `step-5-8` | step | p. 12, (5.8) | P5.3 (step: (5.8)) | — | `VERIFIED` |
| `step-5-9` | step | p. 12, (5.9) | P5.3 (step: (5.9)) | — | `VERIFIED` |
| `prop-5-3` | proposition | p. 11–12 | P5.3 (claim) | — | `VERIFIED` |
| `def-ek` | definition | p. 12 | — | T1.3-proof | — |
| `step-hopf-empty` | step | p. 12–13 | C6a (claim: the deductions for $\chi>0$ and $\chi=0$) | — | `NOT CHECKED` |
| `step-indiv-cum` | step | p. 13 | C6b (claim: fragment: individual ⇒ cumulative) | — | `VERIFIED` |
| `cor-6-1` | corollary | p. 13 | I-f (claim: the ledger writes "= C6.1"); C6.1 (claim) | — | `VERIFIED` |
| `rem-6-2` | remark | p. 13 | R6.2 (claim) | — | `VERIFIED` |

### C.2 Quoted statements, kind `cited` (27)

| Node | Kind | Where | Carries | Named in | Status |
|---|---|---|---|---|---|
| `w1-bumpy` | cited | [1, §2, Theorem 1] | C2.3a (claim) | — | `NOT CHECKED` |
| `w2-fourier` | cited | [2, Section 2] | — | C2.2a | — |
| `w2-cor42` | cited | [2, Corollary 4.2] | C2.2b (claim) | — | `VERIFIED` |
| `w2-lem52` | cited | [2, Lemma 5.2 and its proof] | — | I-f, C6.1 | — |
| `w3-currents` | cited | [3, Propositions 2–3] | C4a (claim) | — | `VERIFIED` |
| `w4-question` | cited | [4, Introduction, pp. 1699–1700] | I-d (claim) | — | `VERIFIED` |
| `w5-cor25` | cited | [5, Corollary 2.5] | — | C4.1a | — |
| `w5-prop26` | cited | [5, Proposition 2.6 and the following boundary discussion] | — | C4.1a | — |
| `w5-liouville` | cited | [5, Proposition 4.1, Definition 4.2, Proposition 4.4] | — | C4.1c | — |
| `w6-thmA` | cited | [6, Theorem A and p. 4 of arXiv v2] | C2.3b (claim) | — | `VERIFIED` |
| `w6-accum` | cited | [6, p. 4 of arXiv v2] | C2.3c (claim) | — | `VERIFIED` |
| `w6-homoclinic` | cited | [6, Theorem A] | C2.3d (claim) | — | `GAP` |
| `w7-spec` | cited | [7, Theorems A and 5.1(iv),(vii), Corollary 6.4; Lemma 3.7, Corollary 3.8] | — | I-g | — |
| `w8-thm11` | cited | [8, Theorem 1.1] | I-h (claim) | — | `VERIFIED` |
| `w8-sec23` | cited | [8, Section 2.3] | — | — | — |
| `w9-hopf` | cited | [9] | C6a (claim: Hopf's theorem) | — | `NOT CHECKED` |
| `w10-thm` | cited | [10, Theorem 1.1 and Corollary 1.4] | I-b (claim) | — | `VERIFIED` |
| `w11-thm11` | cited | [11, Theorem 1.1] | I-a (claim: [11, Theorem 1.1]) | P3.5, C6b | `VERIFIED` |
| `w12-thm14` | cited | [12, Theorem 1.4] | I-a (claim: [12, Theorem 1.4]) | — | `VERIFIED` |
| `w12-finsler` | cited | [12, paragraph after Theorem 1.2] | I-c (claim) | — | `ERROR` |
| `w13-a1` | cited | [13, Proposition A.1 in the published version] | — | C4.1a | — |
| `w14-question` | cited | [14, Introduction, final paragraph] | I-e (claim) | — | `VERIFIED` |
| `w15-wf` | cited | [15, Section 2.3 and Appendix C] | C2.3e (claim: covariance, microlocal ellipticity, empty $\mathrm{WF}_A$ ⇒ analytic) | — | `VERIFIED` |
| `w15-b2` | cited | [15, Proposition B.2] | C2.3e (claim: bounded-sequence criterion) | — | `VERIFIED` |
| `w15-d2` | cited | [15, Proposition D.2] | C2.3f (claim) | — | `VERIFIED` |
| `w16-thm1` | cited | [16, Section 8, Theorem 1] | — | P3.5 | — |
| `w16-thm2` | cited | [16, Section 8, Theorem 2(a),(d)] | — | P3.5 | — |

### C.3 Standard facts, kind `standard` (15)

| Node | Kind | Where | Carries | Named in | Status |
|---|---|---|---|---|---|
| `std-morse-index` | standard | used without a reference | — | C2.1c | — |
| `std-structure` | standard | used without a reference | — | L3.1, L3.3 | — |
| `std-sturm` | standard | used without a reference | — | L3.3 | — |
| `std-herglotz` | standard | used without a reference | — | L3.1 | — |
| `std-stable` | standard | used without a reference | — | P3.4 | — |
| `std-identity` | standard | used without a reference | — | P3.4 | — |
| `std-prokhorov` | standard | used without a reference | — | T1.2-proof | — |
| `std-baire` | standard | used without a reference | — | C6b | — |
| `std-ift` | standard | used without a reference | — | P3.5, T1.3-proof | — |
| `std-morse-lemma` | standard | used without a reference | — | C4.1a | — |
| `std-measure` | standard | used without a reference | — | P4.3 | — |
| `std-sin` | standard | used without a reference | P4.3 (step: step 5: (4.12)) | — | `VERIFIED` |
| `std-gauss-bonnet` | standard | used without a reference | — | — | — |
| `std-conformal` | standard | used without a reference | — | C6a | — |
| `std-variation` | standard | used without a reference | — | C5a | — |

### C.4 Bibliography entries, kind `work` (16)

| Node | Kind | Where | Carries | Named in | Status |
|---|---|---|---|---|---|
| `w1` | work | References | — | — | — |
| `w2` | work | References | — | — | — |
| `w3` | work | References | — | — | — |
| `w4` | work | References | — | — | — |
| `w5` | work | References | — | — | — |
| `w6` | work | References | — | — | — |
| `w7` | work | References | — | — | — |
| `w8` | work | References | — | — | — |
| `w9` | work | References | — | — | — |
| `w10` | work | References | — | — | — |
| `w11` | work | References | — | — | — |
| `w12` | work | References | — | — | — |
| `w13` | work | References | — | — | — |
| `w14` | work | References | — | — | — |
| `w15` | work | References | — | — | — |
| `w16` | work | References | — | — | — |

## D. Nodes with no ledger entry

51 nodes carry no ledger entry. None of them is a claim the ledger lists; they are the bibliography, quoted sources that the ledger confirms only inside the entry of another claim, definitions, standard facts, and the §1.1 paragraph.

### D.1 Bibliography entries (16)

The ledger has no entry for a reference as such. `DEPENDENCIES.md` has one section per reference; its status line is quoted here in its own words.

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

### D.2 Quoted sources without an entry of their own (10)

| Node | Locator in the draft | What the ledger says | DEPENDENCIES.md on the reference |
|---|---|---|---|
| `w2-fourier` | [2, Section 2] | C2.2a: the derived mode equations "match [2, §2]". | [2]: CHECKED. |
| `w2-lem52` | [2, Lemma 5.2 and its proof] | C6.1: "Source [2, Lemma 5.2] confirmed, including the remark that positive curvature is not used." Also the source of I-f. | [2]: CHECKED. |
| `w5-cor25` | [5, Corollary 2.5] | C4.1a: "Sources. [5, Cor. 2.5, Prop. 2.6], [13, Prop. A.1] confirmed." | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w5-prop26` | [5, Proposition 2.6 and the following boundary discussion] | C4.1a: same sentence. | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w5-liouville` | [5, Proposition 4.1, Definition 4.2, Proposition 4.4] | C4.1c: the normalisations are "consistent with … [5, Def. 4.2, Prop. 4.4]". | [5]: CHECKED. All facts used are also classical (Morse–Hedlund, Green) and were re-derived where the manuscript relies on them. |
| `w7-spec` | [7, Theorems A and 5.1(iv),(vii), Corollary 6.4; Lemma 3.7, Corollary 3.8] | I-g: "cited items exist; the lifting step is asserted, not proved". The claim I-g is `NOT CHECKED`; the cited items themselves are not. | [7]: cited items CHECKED; the derived claim NOT CHECKED. Not used in any proof. |
| `w8-sec23` | [8, Section 2.3] | Not named in the ledger. | [8]: CHECKED. Not used in any proof; decisive for the priority discussion (NOVELTY.md). |
| `w13-a1` | [13, Proposition A.1 in the published version] | C4.1a: same sentence as `w5-cor25`; the evidence uses "divergence of rays (Green; [13, Prop. A.1])". | [13]: CHECKED (published version). |
| `w16-thm1` | [16, Section 8, Theorem 1] | P3.5: Dep. "[16]"; the bullet on Whitney is marked ✔. P3.5 itself is `GAP` (G1), for another step. | [16]: CHECKED. |
| `w16-thm2` | [16, Section 8, Theorem 2(a),(d)] | P3.5: as `w16-thm1`. | [16]: CHECKED. |

### D.3 Definitions (10)

These nodes fix notation. Where one contains an assertion that a ledger entry uses, the entry is named.

| Node | Content | Ledger |
|---|---|---|
| `def-g1` | $G_1(M)$, $\mathrm{Met}^\infty(M)$ | not named |
| `def-liouville` | Liouville $m_g$, $\Lambda_g$ (1.1) | C6b uses "Full support of $\Lambda_g$". |
| `def-equidist` | Equidistribution (1.2) | not named |
| `def-nco` | $\mathcal N,\mathcal C,\mathcal O$ (1.3) | not named |
| `def-flow` | Flow $\varphi^g_t$, reversal $R$ | not named |
| `def-orbit` | $\nu_\gamma$, $\eta_\gamma$ (1.5) | not named |
| `def-y` | Common space $Y$ | C2.1b uses the radial identification; T1.2-proof uses "weak continuity of $g\mapsto m_g$". |
| `def-cumul` | Cumulative measures $\mu_N$ (3.4) | C3.2 and T1.2-proof use the measures (3.4). |
| `def-current` | Geodesic currents; $i$ | Restates the continuity of $i$, which is C4a; P4.3 uses the definition of $i$ as "the mass of linked pairs modulo the group". |
| `def-ek` | $E_k$ | T1.3-proof uses the sets $E_k$. |

### D.4 Standard facts (14)

The draft uses these without a reference. The ledger has no entry for any of them; it uses them inside the entries named, and `DEPENDENCIES.md` comments on some in its table "Uncited results on which proofs rely".

| Node | Fact | Used in the ledger entries | DEPENDENCIES.md |
|---|---|---|---|
| `std-morse-index` | Morse index theorem | C2.1c | — |
| `std-structure` | Structure equations of $SM$ | L3.1, L3.3 | — |
| `std-sturm` | Positive Jacobi solutions | L3.3 | — |
| `std-herglotz` | Herglotz boundary values | L3.1 | — |
| `std-stable` | Analytic stable manifolds | P3.4 | "No citation in the manuscript. Standard." |
| `std-identity` | Identity theorem | P3.4 | — |
| `std-prokhorov` | Compactness of $\mathrm{Prob}(Y)$ | T1.2-proof | — |
| `std-baire` | Baire category | C6b | — |
| `std-ift` | Continuation of periodic orbits | P3.5, T1.3-proof | — |
| `std-morse-lemma` | Morse lemma | C4.1a | "Classical; [13] Prop. A.1 covers the first." |
| `std-measure` | Fatou, Lebesgue, dominated convergence | P4.3 | "Used correctly." |
| `std-gauss-bonnet` | Gauss–Bonnet | not named | — |
| `std-conformal` | Conformal curvature | C6a | — |
| `std-variation` | First and second variation | C5a | "Used correctly." (envelope differentiation) |

### D.5 The §1.1 paragraph (1)

`rem-relation` paraphrases the whole of §1.1 in one paragraph. Its sentences are the claims I-a to I-h (statuses: six `VERIFIED`, one `ERROR`, one `NOT CHECKED`), each of which is mapped in section A, where the node is named as input; as a unit it has no ledger entry.

## E. Dependency edges: the ledger against data.json

`data.json` has 234 edges: 70 `about` (the statement names the target), 137 `uses` (the proof uses the target) and 27 `work` (a quoted statement and its reference). An edge from a node to what it depends on is written `node` → `target`.

### E.1 The "Dep." lines of the ledger

| Entry | Depends on | Realized in data.json by |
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

Every immediate dependency of the ledger is present. Seven are realized through a step node of the same claim rather than by a direct edge: the closed-graph half of T1.2 → C2.1b (through `step-bn-closed`), and P5.3 → C4a, C4.1c, L4.2, L5.1, L5.2, C5a (through `step-5-4`, `step-5-6`, `step-5-7`, `step-5-8`, `step-5-9`). T1.1 → C6a is the direct edge to `step-hopf-empty`, which carries C6a together with `w9-hopf`. In T1.1 → C6b the entry C6b is the proof of `thm-1-1` itself; the edge shown is to its fragment `step-indiv-cum`.

### E.2 The dependency graph of the ledger ("essential edges only")

| Line of the graph | Realized in data.json by |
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

References reachable in `data.json` from each main node, against the externals the ledger lists.

| Node | References reachable in data.json | Ledger, "Minimal dependency sets" | Difference |
|---|---|---|---|
| `thm-1-2` | [1], [2], [6], [8], [11], [15], [16] | [2], [11], [1], [6], [15], [16] | [8] is reachable through `def-u` → `w8-sec23`, which is a remark of the draft ("also appears in [8, Section 2.3]"), not a dependency |
| `thm-1-3` | [3], [5], [9], [13] | [3], "classical geometry of surfaces without conjugate points" ([5], [13] in the graph) | [9] is reachable through `step-hopf-empty`; the ledger uses it only for the vacuous case $\chi(M)\ge0$ (footnote of T1.3) |
| `thm-1-1` | [1], [2], [3], [5], [6], [8], [9], [11], [13], [15], [16] | T1.2, T1.3, [11], [9] | the union of the two rows above, [11] and [9]; nothing else |
| `cor-6-1` | [2] | "[2, Lemma 5.2] only (re-proved here)" | none |

The ledger states that Theorem 1.2 and Theorem 1.3 are logically independent of each other. In `data.json` neither `thm-1-3` nor `prop-5-3` is reachable from `thm-1-2`, and neither `thm-1-2` nor `prop-3-5` is reachable from `thm-1-3`. `build_data.py` already refuses circular dependencies.

### E.4 Missing

- The route of Theorem 1.1 on $S^2$ and $\mathbb{RP}^2$ through Corollary 6.1 and [11] alone is not in `data.json`: `cor-6-1` is not reachable from `thm-1-1`, and no node states the sub-case (B.1). The draft does not use this route in its proof of Theorem 1.1 (§6 goes through Theorem 1.2 on all of $\mathcal C$); it is an observation of the audit, also made in §1.1 of the draft as a special case. It has to enter as a node of its own with edges to `cor-6-1` and `w11-thm11`, not as an edge out of `thm-1-1`.
- No other dependency of the ledger is missing.

### E.5 Edges of data.json that are not dependencies in the ledger

- `def-u` → `w8-sec23` (`uses`). The draft only remarks that the construction "also appears in [8, Section 2.3]". This edge is what makes [8] reachable from `thm-1-2`.
- `rem-6-2` → `prop-4-3` (`uses`). Remark 6.2 mentions Proposition 4.3; nothing in it is deduced from the proposition.
- `rem-relation` → `w11-thm11`, `w12-thm14`, `w10-thm`, `w12-finsler`, `w4-question`, `w14-question`, `cor-6-1`, `w7-spec`, `w8-thm11` (`uses`, nine edges). These are the attributions of §1.1, "not used in proofs" in the ledger's words.

All other edges are finer than the ledger and consistent with it: a statement naming a definition, a proof using one of its own steps, an internal preliminary, a standard fact or a quoted source. Examples of the last kind which the ledger records in the evidence and not in a "Dep." line: `cor-3-2` → `step-conj-open`, `prop-3-5` → `step-conj-open`, `step-hopf-empty` → `step-double-cover` (the draft: "The nonorientable case also follows by lifting to the orientation cover"), `thm-1-3` → `step-hopf-empty` (the vacuous cases).

## F. Findings and repairs → nodes

The findings of `AUDIT.md` §7 and the items of `REPAIR_PLAN.md` become nodes. This table fixes which existing nodes each one is attached to.

| Finding | Location given by the audit | Nodes | Ledger ids | Repair |
|---|---|---|---|---|
| G1 | proof of Prop. 3.5, p. 6, paragraphs 2–3; the paraphrase of [6] in §2.3, p. 4 | `prop-3-5`, `w6-homoclinic` | P3.5, C2.3d; inherited by T1.2 and T1.1 | R1 |
| E1 | §1.1, p. 2, first paragraph | `w12-finsler`, `rem-relation` | I-c | R6 |
| M1 | §2.2 | `def-u` | C2.2d | R3 |
| M2 | Lemma 3.1 | `lem-3-1`, `step-3-1`, `def-modes` | L3.1, C2.2c | R3 |
| M3 | Lemma 3.3 | `lem-3-3`, `step-3-3` | L3.3 | R2 |
| M4 | Prop. 3.4 | `prop-3-4`, `std-stable` | P3.4 | R2 |
| M5 | §4.1 | `step-lines` | C4.1a | R4 |
| M6 | Lemma 4.1 | `lem-4-1` | L4.1 | R4 |
| M7 | Prop. 4.3 | `prop-4-3`, `step-4-10`, `step-4-11`, `def-current` | P4.3 | R5 |
| M8 | §1.1 | `rem-relation`, `w7-spec` | I-g | R8 |
| M9 | Lemma 5.2 | `lem-5-2` | L5.2 | none |
| M10 | (5.3), Prop. 5.3 | `step-5-3`, `step-5-6`, `prop-5-3`, `step-2-1` | C5a, P5.3, C2.1b | none |
| M11 | Prop. 3.5 | `prop-3-5`, `w6-homoclinic`, `step-double-cover` | P3.5, C2.3d | R1 |

G1 concerns only the branch of the proof of Proposition 3.5 in which the continued orbit is hyperbolic (`AUDIT.md` §3.F and §8.3, item 3). It reaches `thm-1-2` and `thm-1-1` by inheritance; it does not reach `thm-1-3`, `cor-6-1`, or Theorem 1.1 on $S^2$ and $\mathbb{RP}^2$. M8 also attaches to the node to be added for I-g.

| Repair | Priority | Subject | Findings | Nodes |
|---|---|---|---|---|
| R1 | 1 | Proposition 3.5: remove the finite-regularity detour | G1, M11 | `prop-3-5`, `w6-thmA`, `w6-accum`, `w6-homoclinic`, `w1-bumpy` |
| R2 | 2 | Lemma 3.3 / Proposition 3.4: cite the analytic microlocal facts at their source | M3, M4 | `lem-3-3`, `step-3-3`, `prop-3-4`, `w15-wf`, `w15-b2`, `w15-d2`, `std-stable` |
| R3 | 2 | Lemma 3.1: make the Herglotz step explicit | M1, M2 | `lem-3-1`, `step-3-1`, `def-modes`, `def-u` |
| R4 | 2 | Section 4.1 and Lemma 4.1: two missing sentences | M5, M6 | `step-lines`, `lem-4-1`, `w13-a1` |
| R5 | 2 | Proposition 4.3: bookkeeping remarks | M7 | `prop-4-3`, `step-4-10`, `step-4-11`, `def-current` |
| R6 | 3 | Correct or remove the Liu–Liu attribution | E1 | `w12-finsler`, `rem-relation` |
| R7 | 3 | Add missing comparisons | — | `rem-relation`, `w8-thm11` |
| R8 | 3 | Soften or prove the no-focal-points claim in §1.1 | M8 | `rem-relation`, `w7-spec` |
| R9 | 3 | Bibliographic details | — | `w6`, `w11`, `w13`, `w15`, `w3`, `w3-currents`, `step-4-1` |

M9 and M10 are covered by no item of the repair plan. The items of Priority 4 ("source-level confirmations the author should do personally") and Priority 5 ("optional improvements") carry no R number; they are not carried out and are listed in the Audit section of the reader.

## G. What the comparison requires in data.json

**Nodes to add.**

1. A node for I-g, the claim of §1.1 on metrics without focal points; `rem-relation` and `w7-spec` are its neighbours.
2. Two nodes for the sub-cases of Theorem 1.1 that the ledger marks `VERIFIED` (B.1): $S^2$ and $\mathbb{RP}^2$ through `cor-6-1` and `w11-thm11`; $\chi(M)<0$ on the residual subset of $\mathcal O$ through `thm-1-3`.
3. One Example node per test of B.2.
4. One node per finding (G1, E1, M1–M11) and per repair (R1–R9), attached as in section F.
5. Reference nodes for the works `NOVELTY.md` recommends citing (De Rosa–Halavati, Rodriguez Hertz–Rodriguez Hertz–Wu, Flaminio 1992) and for the substitute sources the audit used (Bonahon 1986, Green 1954, Hörmander, Contreras–Paternain, Contreras–Mazzucchelli), with only the bibliographic data the reports give.

The kinds and the field layout of these nodes are settled with the author before anything is added.

**Labels and attributions found wrong while mapping.** The full comparison of every statement and proof with the draft and the ledger is a separate step; these are the cases that affect what corresponds to what.

- `w6-thmA` is titled "[6] Theorem A". Its statement is the genericity statement (C2.3b), which the ledger finds in the Introduction of [6], attributed to Contreras–Paternain. Theorem A of [6] is the homoclinic statement (C2.3d, `w6-homoclinic`). The node also gives a definition of Kupka–Smale in parentheses that is not in the draft.
- `w6-homoclinic` says "closed oriented surface"; the draft says "a Kupka–Smale surface metric".
- `w12-finsler` states as a fact of [12] what the ledger records as absent from the cited version (I-c, E1).
- `w7-spec` attributes "which have Liouville measure zero" to [7]; in the draft this is a sentence of the manuscript.
- `std-sin` is equation (4.12) of the draft, which the ledger confirms inside P4.3; it is filed as a standard fact.
- `rem-relation` is a paraphrase of §1.1, not the text of the draft.

## H. Statistics

**Ledger ids by status** (48 ids): `VERIFIED` 40, `GAP` 4, `ERROR` 1, `NOT CHECKED` 3.

**Ledger ids by relation:** one-to-one 31, one-to-many 16, no node 1. Shared nodes (carrying more than one id): `thm-1-1` (T1.1, C6b), `thm-1-2` (T1.2, T1.2-proof), `thm-1-3` (T1.3, T1.3-proof), `step-conj-open` (C2.1a, C2.1c), `step-double-cover` (L3.1, C6.1), `step-weak-limit` (C3.2, T1.2-proof), `def-c-nu` (C4.1b, C4.1c), `cor-6-1` (I-f, C6.1).

**Nodes by status** (116 nodes):

| Kind | `VERIFIED` | `GAP` | `ERROR` | `NOT CHECKED` | no ledger entry | total |
|---|---|---|---|---|---|---|
| theorem | 1 | 2 | 0 | 0 | 0 | 3 |
| proposition | 3 | 1 | 0 | 0 | 0 | 4 |
| lemma | 6 | 0 | 0 | 0 | 0 | 6 |
| corollary | 2 | 0 | 0 | 0 | 0 | 2 |
| remark | 1 | 0 | 0 | 0 | 1 | 2 |
| step | 23 | 0 | 0 | 1 | 0 | 24 |
| definition | 7 | 0 | 0 | 0 | 10 | 17 |
| cited | 13 | 1 | 1 | 2 | 10 | 27 |
| standard | 1 | 0 | 0 | 0 | 14 | 15 |
| work | 0 | 0 | 0 | 0 | 16 | 16 |
| **all** | **57** | **4** | **1** | **3** | **51** | **116** |

- `GAP`: `w6-homoclinic`, `thm-1-1`, `thm-1-2`, `prop-3-5`.
- `ERROR`: `w12-finsler`.
- `NOT CHECKED`: `w1-bumpy`, `w9-hopf`, `step-hopf-empty`.

**Items without a counterpart.**

- Ledger ids with no node: 1 — I-g. The claim exists only as a clause of `rem-relation`; the node is added with the audit data (section G, item 1), after which this count is 0.
- Ledger content without an id and without a node: the two sub-cases of T1.1 (B.1) and the eleven counterexample tests (B.2). Nodes are added for all of them (section G, items 2 and 3).
- Nodes with no ledger entry: 51, listed one by one in section D with the reason (16 bibliography entries, 10 quoted sources, 10 definitions, 14 standard facts, the §1.1 paragraph).
