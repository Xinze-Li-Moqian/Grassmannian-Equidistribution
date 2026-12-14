# lead1-proposition53-acceptance-v1: acceptance review of GE-P5.3

## Identity and scope

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage acceptance (fresh session; authored nothing in package selection).
- Task / Dispatch: task_f9278ca649d5 / ctx_53231361def9 (Orca session 348a1a99-fea2-4281-914e-8dea09877882). Verdict-line identity: `ctx_53231361def9`.
- Assigning lead: Lead 1 (through the Task). Independent copy: intake dispatch:ctx_6b3063b291d6.
- Scope: `acceptance` for the constitutional node GE-P5.3 v1 (n1:00000000fa227152). Sixth sole node of the chain ordered by msg_61646581086b; Claude routing per msg_afaf9096cd37.
- Date: 2026-12-14.

## Reviewed bytes

Candidate commit a4107d233d7736c50718761e8ce6d65e6fa422c3 (branch formalize-thm11). Hashes from `campaign_ops.py receipt-hashes --commit a4107d233d7736c50718761e8ce6d65e6fa422c3 ...`:

- sha256 3d66543c2ad82dbdc2a9fd42dadc8a367748cda2b4ed87ef44e16dbc5bf561af  blueprint/nodes/GE-P5.3.md
- sha256 ef43e9b1e2cb0ec46410bc72d63dc6e53c470125c9585814d92d4bbd31237455  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Proposition53.lean
- sha256 c6aca91e9ad6e571ca37372d59ba243bcaf8d066fc910674b69b34c717c34682  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Proposition53.lean
- sha256 f14fc845cda708b101018f35cc38725477559703b90aabdda981bfde8455dfaf  campaign/reviews/lead1-proposition53-integration.json
- sha256 7d637f74d84ec5e39050a2fc13490ed5c509b3eeb6e103ba4f228973f866ce09  campaign/reviews/selection-expansion-v2.md
- sha256 b7c29dc1864be86e2f055526f29d83da1439e05bb0c12405437654572f9f4741  overleaf/sections/05-selection.tex
- sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex

The node, frozen and provider files are unmodified in the working tree against the candidate (`git diff --stat a4107d233 -- <three files>` empty) and unchanged between the integration commit 4534a0691 and the candidate (`git diff --stat 4534a0691 a4107d233 -- formalization_Yangyang blueprint/nodes/GE-P5.3.md` empty). The module and node hashes above equal those recorded in the integration manifest.

## Mechanical evidence reused

From `campaign/reviews/lead1-proposition53-integration.json` (schema campaign-integration-manifest/v2, commit 4534a0691ed37f83a9ebaeb1c903d692723a87d8, verdict PASS, `build: false`): `lean` PASS with GE-P5.3 `proved`; `status` notes "GE-P5.3 formalized, conditional on external stub(s) GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn"; fingerprint recorded = live = n1:00000000fa227152; importers (GE-C1.2, GE-S5-residual, GE-S6-O, GE-T1.1, GE-T1.4) keep their fingerprints; freeze-to-current lists only "imports its provider" and "body links the provider"; provider-chronology PASS (provider added c98c4fbf1); holes PASS; import-closure PASS. I did not rerun Lake, the checker's `--lean`, or an axiom check. No build/axiom receipt is part of this manifest; the import-closure note records that both modules are not reached from the root `GrassmannianYangyang.lean`, so the full build and axiom check (remote_verify.py) must cover them by module list.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-P5.3 | PASS, conditional on exactly GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn (not complete) |

## Statement fidelity

Source (overleaf 05-selection.tex:21-28 and paper 05-selection.tex:118-125, identical up to the macro `\LiouvilleProb{g}` vs `m_g`): "Each g∈O admits metrics h_j∈O and closed h_j-geodesics γ_j with h_j→g smoothly, η_{γ_j}⇀m_g", under the section convention χ(M)<0 (paper 05:3, overleaf 05:3).

Frozen `GrassmannianYangyang.proposition53`: closed connected 2-manifold M (compact, T2, second countable, Borel, `ConnectedSpace`, model `B` with `finrank ℝ B = 2`), `hχ : surfaceEuler B M < 0`, a reference metric `r`; for every `g : interior {g | NoConjugatePoints g}` there are `h : ℕ → interior {…}` and `a n : MarkedOrbit (h n).val` with `Tendsto h atTop (𝓝 g)` and `Tendsto (n ↦ referenceOrbit r (h n).val (a n)) atTop (𝓝 ((liouville g.val).map (radial g.val r)))`.

- O = interior of the no-conjugate-points set in the smooth topology on `SmoothMetric`: matches; h_j ∈ O is enforced by the subtype, and `Tendsto h` in the subtype topology is smooth convergence.
- Closed h_j-geodesic ↔ `MarkedOrbit (h n)` = `(geodesicFlow (h n)).PeriodicTrajectory` (nonstationary return with full positive period, powers retained, per the Conventions). η_γ is the symmetrized orbital probability; `referenceOrbit r g a` is `(symmetrizedOrbit g.reverse a).map (g.radial r)`.
- Weak convergence on varying bundles is realized by radial transport to the fixed reference sphere S_r M; the target `(liouville g).map (radial g r)` is m_g transported. Since `r` is arbitrary, this is the source's convergence. Matches the two constitutional statement passes (A, B).
- The χ<0 hypothesis is retained as `hχ`; the Open issue records that the nonnegative case is handled separately. Retained as required.

PASS on fidelity.

## Chronology

- Frozen module drafted at e79bd3e23 (2026-12-13 15:20 -0500, `by sorry`), statement reviews A (ctx_848429e196ad, launched 20:56:14Z) and B (ctx_9b788ceac6d7, launched 20:56:23Z) with verdict commit cb92b1094 (16:13 -0500), an ancestor of the freeze 4d31009c1 (16:21:44 -0500). Reviews precede the freeze.
- Expansion review selection-expansion-v2 (ctx_ae3be21d5d2a) published at 811bae995, after the freeze and an ancestor of the provider commit c98c4fbf1 (23:20 -0500). The provider does not predate the freeze or the expansion.
- dc2b46f9d (07:20:14 -0500 on 12-14) and 0bbdccc09 (07:21:27) follow; GE-S5-limit was accepted at aab304118, an ancestor of the candidate. GE-S5-current, GE-S5-diagonal, GE-S5-normalize, GE-S4-hyp, GE-S4-domain, GE-S4-radon and GE-S2-liouville are `accepted` at the candidate.

## Changes after the freeze

- dc2b46f9d (cycle break): removes exactly `public import GrassmannianYangyang.Frozen.Paper.Proposition53` from the provider and adds the eight `public import` lines SurfaceEuler, NoConjugatePoints, SmoothMetric, MarkedOrbit, ReferenceOrbit, Radial, Liouville, GeodesicFlow, which are verbatim the frozen module's statement imports. No other line changed. Confirmed.
- 0bbdccc09 (canonical link): frozen module gains `import GrassmannianYangyang.Provider.Paper.Proposition53` and replaces `by sorry` with `Provider.proposition53 hχ r`. Statement text unchanged (`git diff 4d31009c1 a4107d233` of the frozen file shows only these two hunks). This is the permitted import/link change; the "subsequent import migration" leaves no other diff in either module.

## Proof route (provider at c98c4fbf1/dc2b46f9d) against source 05-selection.tex:127-202

1. One disk and one boundary action. `auxiliaryHyperbolicModel o hχ` (GE-S4-hyp) is called once; the same `hAux, e, deck, boundary, hdist, hdeckE, hdeckB`, the covering `p := proj ∘ e.symm` (with `hp`, `hpe`), and the single `action` are passed to every later call (domain, radon, current, diagonal, limit). No second model appears. Confirmed.
2. Induced action on unordered endpoints. `endpointSpace` is the frozen `E` encoding {u,w}, u≠w on the unit circle, by (u+w, uw). `mapEndpointFun` picks representatives by choice; `unordered_pair_eq` (Vieta: equal sum and product force the same unordered pair) and `mapEndpoint_apply_eq` show the image is independent of the choice; distinctness is preserved by injectivity of φ. Continuity is proved sequentially by compactness of S¹×S¹ and uniqueness of limits. `inducedEndpointAction` is a homomorphism into `E ≃ₜ E` (inverse from δ⁻¹, `map_one'`, `map_mul'`). `hact` is exactly the compatibility hypothesis that the frozen inputs require. Mathematically sound.
3. Disk/domain compatibility. `intersectionFundamentalDomain hAux o e hdist deck boundary action hdeckE hdeckB hact` (GE-S4-domain) supplies the measurable fundamental domain D for the diagonal action on the intersection set, with the same e/deck/boundary/action.
4. Liouville current. `unnormalizedLiouville_invariance` derives reversal and flow invariance of L_g = (area g).mass • liouville g from `liouvilleMemAdmissible` (GE-S2-liouville) via `Measure.map_smul`. `endpointCurrentRadon` (GE-S4-radon) `.2` applied to L_g gives Cg with `liouvilleCurrent g p hp Cg` (by definition `(endpointCurrent g p hp).2.2 (unnormalizedLiouville g)`) and membership in `geodesicCurrents action`. This is C_g of the source.
5. Fixed weighted sequence. `fixedCurveCurrentSequence` (GE-S5-current) gives w>0, nontrivial δ_n, closed-curve currents c_n, `ofReal (w n) • c n → Cg` and `w n · ℓ_h(c n) → ℓ_h(Cg)` for every h without conjugate points (source eqs. approx-current and length-limit, "for every h∈N"). The sequence is fixed once and passed unchanged to the diagonal step.
6. Common indices and orbits. `diagonalSelection` (GE-S5-diagonal) returns one `i` (StrictMono), `h m ∈ interior {…}`, `h → g`, and `a m`, with ν_m = toNNReal(w_{i m} · period(a m)) • symmetrizedOrbit, endpoint current of ν_m equal to ofReal(w_{i m}) • c_{i m}, π_*ν_m → area g and the current limit (eq. diagonal). The same `i, h, a` are used for the limit, the normalization and the witness. Weight and period factor: the source's ν_m = w_{n(m)} ν_{γ_m} with ν_γ the unnormalized (time) orbital measure of mass = period, so w·period times the probability is correct.
7. Base/current limits to the reference bundle. `diagonalMeasureLimit` (GE-S5-limit) takes r, g, h with interior membership and convergence, the same e/p/hdist/action, ν_m, α_m = ofReal(w_{i m}) • c_{i m}, C = Cg, `hEnd`, `hArea`, `hCg`, `hCur`, and gives ν_m.map(radial (h m) r) → L_g.map(radial g r) in FiniteMeasure(S_r M) (source 195-200). Invariance and reversal symmetry of ν_m are carried inside the endpoint-current relation (its third component requires `NoConjugatePoints`, reversal and flow invariance), so no separate hypothesis is needed.
8. Normalization. `normalizeWeightedOrbits` (GE-S5-normalize) with r, g, h, a, w∘i, positivity `hw (i m)` and the step-7 limit, whose weight is syntactically the same `toNNReal (w (i m) * (a m).period)`, yields the probability convergence `referenceOrbit r (h m) (a m) → (liouville g).map (radial g r)` on the reference bundle (source 200-202). The witness lifts h to the subtype with `tendsto_subtype_rng`.

Every frozen input the provider imports (AuxiliaryHyperbolicModel, IntersectionFundamentalDomain, EndpointCurrentRadon, LiouvilleAdmissible, FixedCurveCurrentSequence, DiagonalSelection, DiagonalMeasureLimit, NormalizeWeightedOrbits) is invoked, each in the exact case used; no unused paper import. The remaining proof_inputs (GE-D1-admissible, -area, -base, -reverse, -sym, GE-D4-L, -current, -curve, -intersection, -length, -mass, -push) are the definitions appearing in those statements and in ν_m. Paper-only edges of the source proof (density theorem of §4, Lemma 5.1, eq. invariance-limit, lem:current-continuity, prop:angular) are not invoked directly by GE-P5.3; they live inside GE-S5-current, GE-S5-diagonal and GE-S5-limit, whose acceptance covers them.

## External stubs

The integration manifest and the checker report exactly GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn. Each node has `external: true`, status statement-frozen, a cited source, and a passing statement review in its log (currents-bonahon-statement-v1, GE-X-liouville-statement, GE-X-morseIndex-statement, geodesics-tracking-statement-v1, dynamics-symplectic-return-statement-v3 after two fails). The holes check reports no other `sorry`/`axiom` in the package modules. GE-P5.3 is accepted only as conditional on exactly these five, never complete or audited while any remains.

## Findings

No blocking finding.

- N2 (nit, carried from selection-expansion-v2, not addressed). Step 1 still says GE-S4-hyp gives a "free, properly discontinuous, cocompact deck action on the closed disk and ideal boundary circle"; those properties are stated for the deck action on the universal cover, while on the closed disk and the circle only equivariant homeomorphism actions are given (the circle action is not free). The provider does not rely on the misattribution.
- N3 (nit, carried, not addressed). Step 3 writes `symmetrizedOrbit(ι_{h_m}, a_m)`; the frozen argument and the provider use `reversal (h m)`. Notation only.
- N4 (nit, new). Steps 3-4 attribute invariance and reversal symmetry of ν_m to `symmetrizedOrbit_flow`/`symmetrizedOrbit_reversal` and describe GE-S5-limit as taking "invariant reversal-symmetric" measures. In the Lean route these properties come from the endpoint-current relation returned by GE-S5-diagonal, and GE-S5-limit has no separate invariance hypothesis. Narrative only; the route is correct.

## Not checked

- No Lake build, `check_blueprint.py --lean` rerun or axiom check (reused the integration manifest, which has `build: false`; no separate axiom receipt reviewed).
- Source fidelity of the five external stubs was not re-derived from the cited references; I relied on their recorded statement PASS reviews.
- Proofs of the accepted inputs GE-S5-current, -diagonal, -limit, -normalize, GE-S4-hyp/-domain/-radon, GE-S2-liouville (only their frozen statements were compared with the uses).

## Name check

`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead1-proposition53-acceptance-v1.md` (from `formalization_Yangyang/`): `OK check-names: 1 file(s), 22 distinct name(s), 22 found in sources, 0 by Lean probe, 0 unresolved`.
