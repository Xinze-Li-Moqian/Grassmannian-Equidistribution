# Source review · Theorem 1.1 blueprint draft

**Verdict: REVISE** (12 findings below; none of them concerns the wording of the nine constitutional statements).

## Identity and scope

- Reviewer: claude / claude-opus-5-5 / high, role reviewer, stage `source`, pool index none.
- Task `task_6dffbb457cce`, Dispatch `ctx_3a175dae2004`, terminal `structworker_3230c9d8-357b-4d02-b0ce-a33e20ea6ba9`.
- Independence: I authored no part of the draft. The draft's author is the orchestrator (Codex gpt-6.3-astra, `ctx_f2436e50323e`).
- Reviewed commit: `efb613fbfb36883f9cf63cb9d9e06970790f9339` (branch `formalize-thm11`).
  - `blueprint/nodes` tree `abd1b4a80e4dc1cc7941be8dce9a7d2526b313dd`.
  - `blueprint/inventory.json` SHA-256 `55ba82ca38ebc11155fc5ec607c2f56f708b7f343b6410d40ddde02c73491df1`.
  - `blueprint/DRAFT.md` SHA-256 `629beeecf97359d8fdc4630bbd1a7f91ed1d62c1eb33f44a9f66b97a77641507`.
- Concurrent edits: while I reviewed, dispatch `ctx_621695412063` changed the *Lean correspondence* sections of 18 definition nodes in the working tree. I checked that the Statement, Conventions and front matter of all 18 are byte-identical to `efb613f`. This review covers `efb613f` only.
- Sources read in full, with line numbers:
  - `overleaf/sections/01–06`;
  - `paper/sections/01–06` and `paper/references.tex`;
  - `audit/CLOSING_LEMMA.md` §§II, III.H–I and V;
  - `audit/G1_INDEPENDENT.md`, lines 1–100.
- Source hashes: every hash recorded in `inventory.json` `source_files_sha256` that I recomputed matches, covering the 12 section files, `CLOSING_LEMMA.md` and both `main.pdf` files.

## Findings

Each finding gives the node ID, the locator, the problem and a suggested fix.

1. **Cited results on the Theorem 1.1 path are modelled as ordinary provable leaves.**
   - Nodes:
     - GE-S6-Hopf (Hopf p. 47; paper 6:4–7). This node is on the 1.4 → 1.1 path through GE-S6-empty.
     - GE-S4-Bonahon (Bonahon Props. 4.4–4.5; paper 4:24–29).
     - GE-S4-track (Gouëzel–Shchur Thm. 1.1 = `\bibitem{Morse}`; paper 4:78–85).
     - GE-S4-diverge (Green 1954 and Mamani–Ruggiero Prop. A.1; paper 4:96–98).
     - GE-S2-WF-local, GE-S2-WF-map and GE-S2-WF-X (Strohmaier–Witten Prop. B.2, §2.3 and App. C; paper 2:252–258). These are on the path through Lemma 3.3 → Prop. 3.4 → Prop. 3.5 → Thm 1.3.
     - GE-S4-hyp (existence of an auxiliary hyperbolic metric; its only input is GE-S6-GB).
     - GE-S6-GB (global Gauss–Bonnet tied to the CW Euler characteristic).
   - Problem: each node has `proof_inputs: []`, no `external` flag and a paraphrased statement, not the quoted cited statement.
   - Consequence: DRAFT's "16 registered inputs reachable from 1.1" understates the boundary. Any status `conditional_on` derived later would omit these inputs. Statements of cited results must be quoted from a source someone has read (sources module).
   - Fix, for each node, one of two things:
     - (a) make it an `external: true` stub with the verbatim cited statement and a locator checkable against `references.tex`. This needs an owner decision to extend the registry.
     - (b) keep it as a step with an explicit proof plan. `audit/CLOSING_LEMMA.md` III.H gives an independent proof of Hopf's sign and equality case, and III.G a direct proof of ray divergence. For GE-S4-hyp, add the Tau Ceti existence theorem as an input.
   - Record the decision in DRAFT's table of the external boundary.

2. **GE-L5.2 is routed through two external stubs that the paper never cites.**
   - Nodes: GE-L5.2, GE-S5-iterate, GE-S5-prime, GE-X-greenLine and GE-X-primeReturnPerturbation (paper 5:62–95).
   - The route: `proof_inputs` of GE-L5.2 are [GE-S5-match, GE-S5-iterate]. GE-S5-iterate leads to GE-S5-prime, which uses greenLine (Contreras–Mazzucchelli), primeReturnPerturbation (Contreras-Barandiarán–Paternain) and symplecticReturn.
   - Neither of the first two works is in `paper/references.tex`. The paper's own nondegeneracy proof needs no external input: Fermi bump (GE-S5-Fermi) plus periodic index and minimality (GE-S5-periodic, GE-L5.1). Both of those nodes are off the 1.1 path.
   - Result: Theorem 1.1, through Thm 1.4, depends on two stubs the source does not use.
   - GE-X-primeReturnPerturbation is "the fixed-orbit specialization of the proof" of CBP Thm. 4.1 (`formalization/ExternalInputs/GeodesicReturn.lean` docstring). That is not a stated result, so it cannot meet the rule that an external stub states exactly what the cited source proves.
   - GE-S5-prime and GE-S5-iterate cite paper 5:62–95 and 5:78–95, text whose argument they do not follow.
   - Fix:
     - Set GE-L5.2 `proof_inputs` to the source route: [GE-S5-exist, GE-S5-shrink, GE-S5-match, GE-S5-Fermi, GE-S5-periodic].
     - Keep the return-perturbation route as a labelled alternative outside the DAG, or get owner approval for the two non-paper externals.
     - Give GE-S5-prime and GE-S5-iterate their actual literature sources, marked "replaces paper 5:62–95".

3. **More external inputs come from outside the paper or replace its own argument.**
   - GE-X-blpSzego (BLP Def. 2.3, (2.8), (4.1)) replaces the elementary argument that both editions give: overleaf 2:210–219 and paper 2:118–134 derive XF = 0 from the mode equations. The paper does not cite BLP for this step.
   - GE-X-liouville and GE-X-morseIndex cite PSU, which is not in the reference list. The paper treats Liouville invariance and the index theorem as standard.
   - All three carry `variant: source` with no "substitute source" label.
   - Fix: label them as substitute or project inputs, in the nodes and in DRAFT. For blpSzego, prefer the source proof through GE-S2-Fourier, which already exists.

4. **External stubs do not state the cited results exactly.**
   - All 13 GE-X-* nodes have one-line paraphrases, such as "Generic base equidistribution with smooth tests" or "Analytic stable graph near a planar saddle…".
   - GE-T2.8, GE-T2.10 and GE-T2.11 reproduce the Overleaf restatement, not the cited paper.
   - Fix: give the verbatim statement with result number, page and version, and list every normalisation.
   - GE-X-contrerasOliveira needs a specific check. The registered `External.ContrerasOliveira` asserts an *asymptotic phase* at both ends, which is the strong-stable form. CO Thm. A as cited, and Overleaf Thm 2.14, assert a homoclinic point. Either quote CO proving the phase form, or weaken the stub and derive the phases from the asymptotic-phase property of hyperbolic orbits.
   - GE-X-liStaffa: confirm that the scope of Li–Staffa Thm 1.1 matches `External.LiStaffa`. The points to check are nonorientable surfaces, a residual set in C^∞, and smooth tests.

5. **The generalisation beyond χ < 0, and one anchor.**
   - Nodes: GE-S5-move, GE-S5-continue and GE-L5.2 (`variant: generalized`).
   - By GE-S6-empty, O is empty when χ ≥ 0, so the all-χ form is vacuous there. Yet it is justified through the project route of finding 2.
   - Fix: state GE-S5-move at §5 scope (hχ), or derive the all-χ form from GE-S6-empty.
   - The GE-S5-move anchor `prop:selection (overleaf 5:21)` is inappropriate. The content is in the proof of Thm 1.4 (paper 5:211–214; Overleaf placeholder 5:31), so anchor it at `thm:individual`.

6. **GE-L5.1 competitor class** (overleaf 5:6–9; paper 5:9–25).
   - The Lean scope is piecewise C¹ loops with a common monodromy. The source says "free homotopy class".
   - The node is labelled `variant: source`.
   - Fix: label the restricted scope, and record that consumers (GE-S5-log, GE-S5-shrink, GE-S4-crofton) compare only smooth curves. Alternatively, add the approximation bridge.

7. **GE-S6-lower locator.**
   - The source includes paper 6:69–71. That passage concerns stationary points of the GR quotient flow in the aside on surfaces without focal points, not the proof of Thm 1.1.
   - The paper's justification is at 6:27–29: the injectivity-radius bound.
   - The node argues instead from "no stationary points + compactness". That argument is valid but different.
   - Fix: drop 6:69–71 and label the argument as an alternative.

8. **Range in DRAFT.md, "Coverage and editions".**
   - The sentence "reference statements at paper/sections/01-introduction.tex:153–170 are now Theorems 1.3 and 1.4" gives the wrong range.
   - The rigidity theorem is at 1:142–152; 153–161 is eq:orbital and 163–170 is thm:individual.
   - Fix: change the range to 142–170.

9. **Equation labels that differ between editions are left as unresolved tokens in statements.**
   - GE-L2.7 has "take u=μ in `eq:positive-modes`". GE-T1.3, which is constitutional, has "satisfies `eq:grassmannian`". GE-L2.1 has `eq:flow-invariance`.
   - `eq:positive-modes` is overleaf F = 1 + 2Σu_k but paper u = Σa_k e^{ikθ}.
   - `eq:herglotz` is the overleaf Abel formula but paper F = 1 + 2u.
   - The draft records these collisions (GE-L2.6 note, GE-L2.7 doubt, DRAFT), but the statements still use bare labels.
   - Fix: write out the display, with its edition, at least in GE-T1.3 and GE-L2.7.

10. **GE-D1-lines and GE-D1-law (note level).**
    - The Grassmannian type is built per metric (`g.Grassmannian` from the RiemannianBundle of g). The source G_1(M) does not depend on the metric, and GE-T1.1 quantifies over C(g.Grassmannian).
    - The two are equivalent through the canonical homeomorphism.
    - Fix: label this as a project representation, or record the identification.

11. **The audit file G1_INDEPENDENT.md is not recorded.**
    - The brief names it as a source, but the draft neither references it nor pins it in `source_files_sha256`. Its SHA-256 is `1a05daaf0ac7e96f2614cd7d5a75698dceba2e464231cc62f3e5c0a17440811f`.
    - The reference edition already contains its replacement text (paper 2:140–247 and 3:208–329), so no node needs it.
    - Fix: record it as consulted and superseded, or pin it.

12. **Nodes with no consumer, including duplicates (minor).**
    - GE-L2.1, GE-L2.7, GE-L2.9, GE-S2-gap, GE-S2-generator and GE-S3-C2 are off the 1.1 path, although the paper invokes their content:
      - kernel convergence at paper 3:32–35;
      - eq:invariance-limit at 4:173 and 5:196;
      - C² persistence at 3:267–304.
    - Consumers use parts or alternatives instead: GE-S3-gap proves the first-derivative case inline, GE-S2-weak is used, and GE-S3-open is used.
    - This is acceptable as labelled. Either prune the nodes or wire them, so that whole-paper coverage counts are not inflated by orphan nodes.

## What I checked, and how much

**1. Coverage.**
- The 33 Overleaf result environments each have one primary node.
- All 95 `\label`s in both editions occur in the inventory.
- Every line with a `\cite` in both editions has its `Cite-*` row; I checked this by script, with zero missing.
- The 34 editorial placeholders and 26 headings are excluded.
- The 18 excluded citations and overview passages are justified. These include Constantine at 4:70, Hörmander Thm 8.5.6′ at 2:259 (SW D.2 states its consequence) and Contreras Thm C p. 770.
- I walked every proof paragraph of paper §§3–6 and each subsection of §2 against the step rows. Each maps to a node.
- **No numbered result, definition or substantive step is missing, and none is wrongly excluded.**

**2. Locators.**
- By script, I checked all 533 inventory locators and the source fields of all 233 nodes. They resolve to existing files with in-range lines.
- Every `label (file:line)` anchor in node sources contains that label within one line; there are 0 mismatches.
- By hand, I read the ranges of all 34 constitutional candidates and all 78 nodes from §§4–6 on the Theorem 1.1 path (about 108 distinct nodes) against the text, plus the 16 external nodes.
- Problems found: findings 2, 5, 7 and 8. The rest are correct.
- I recomputed the closure of the Thm 1.1 path: 202 nodes, no cycles, no dangling inputs.

**3. Statement fidelity.**
- The nine constitutional statements match the source. The Statement texts of GE-T1.1, GE-T1.3, GE-T1.4, GE-P3.5, GE-P5.3 and GE-C1.2 are verbatim Overleaf. GE-S2-closed and GE-S6-empty match paper 1:138, 2:56–60 and 6:3–16.
- I also read the draft Lean shapes against the source:
  - Residual sets are taken in the subtypes C and interior O.
  - GE-P5.3 adds hχ < 0 (labelled under Conventions) and a reference metric r, with η transported radially, which matches the paper's Y = S_{g*}M.
  - GE-T1.4's distinctness uses images in M, matching "geometric image" at paper 5:220.
  - The density clause of GE-T1.1 is for the selected sequence, which is how the proof at paper 6:42–45 reads.
- The 25 defining notions:
  - Arclength weighting: GE-D1-projected integrates over [0, marked period] of the unit-speed flow, normalised by the sum of periods.
  - Oriented versus unoriented: GE-D1-line identifies ±v; GE-D1-sym is the midpoint of the orbit law and its image under R; GE-D1-orbitLaw is the Haar probability on the circle of length ℓ.
  - GE-D1-admissible has the three conditions of Definition 1.1 and (1.4).
  - GE-D1-region: N is defined by complete geodesics, and O is the C^∞ interior.
  - GE-D1-metric states the compact-open C^∞ topology. I did not check the Lean topology instance.
  - χ cases: §§4–5 nodes carry χ < 0, and GE-S6-empty carries χ ≥ 0.
  - Differences found: findings 9 and 10.

**4. Edition differences.**
- Theorem numbering: Overleaf 1.3/1.4 correspond to reference 1.2/1.3. Node IDs follow Overleaf, sources cite stable labels plus both line ranges, and no node uses reference numbering.
- The local lemma sits in Overleaf §3 and reference §2. GE-L3-local and its steps cite both placements consistently.
- Definition 1.1 and Corollary 1.2 exist only in Overleaf; Corollary 1.2 cites `audit/CLOSING_LEMMA.md:39–87`, and I verified that this is exactly the proof.
- Overleaf L2.1–T2.14 restate reference prose, and the locators pair them correctly.
- Inconsistencies: findings 8 and 9 only.

**5. External nodes.**
- The 16 external nodes match the 16 registered `ExternalInputs.*` declarations one to one. The file and line of each declaration are correct in the reviewed tree. Commits 836d63c and 2341bde are ancestors of efb613f.
- Twelve citations can be checked against `paper/references.tex`: BLP ×4 (including T2.8), SW, Contreras ×2, CO, Abbondandolo–Majer, Whitney ×2 and Li–Staffa.
- Four cite works that are not in the list: PSU ×2, Contreras–Mazzucchelli and Contreras-Barandiarán–Paternain (findings 2 and 3).
- I compared `External.LiStaffa`, `External.Contreras`, `External.ContrerasOliveira` and `External.BLPSingularSupport` with the node statements; see finding 4.
- I could not verify page numbers inside the cited works: there are no local copies and no `literature/` register.

**6. The 27 recorded doubts.**
- Real, a missing or unregistered input on the 1.1 path (finding 1): L2.9, S4-Bonahon, S4-diverge, S4-track, S6-Hopf, S4-hyp, S6-GB.
- Real but minor:
  - L5.1 (finding 6).
  - S4-count: the source does not argue measurability of the crossing count in Tonelli at paper 4:227–238. The expansion should supply it.
  - L3-local: not a source gap. GE-D2-jet must define the first Birkhoff coefficient so that the Contreras (3)–(4) normal form follows.
- Real, but only for whole-paper coverage, off the 1.1 path: S1-nonpositive, S6-quotient, S6-null, S6-spec, S6-inject.
- A real difference between editions with no mathematical gap: L2.7. The kernel and all its θ-derivatives converge uniformly away from the pole, which is elementary.
- Not real; these record proof status or routes and should become notes: P4.3, S2-Fourier, S2-gap, S2-generator, S3-C2, S3-iterate, S3-scale, S5-continue, S5-move, S5-variation, T1.4.
  - The source argues S3-C2 at 3:267–304, and the smooth-topology version is enough.
  - The source handles the χ split of T1.4 at 6:3–16.
- Total: 10 real + 5 off-path + 1 edition + 11 not real = 27.

## Not checked

- Lean semantics: Tau Ceti definitions, topology and measurable instances, the meaning of `PeriodicTrajectory`, and whether `FiniteCWType.of_isManifold` is proved. These belong to the statement stage.
- The texts of the cited papers.
- The 121 display rows individually.
- Locators of §2–3 nodes other than the constitutional ones and those cited above (only the script checks).
- Proof correctness, which is outside the source stage.
- I made no edits outside this report. I ran no checker modes that write.
