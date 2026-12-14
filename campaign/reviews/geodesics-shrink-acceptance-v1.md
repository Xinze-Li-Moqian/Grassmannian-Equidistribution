# geodesics GE-S5-shrink acceptance review v1

## Verdict

- `GE-S5-shrink` (`GrassmannianYangyang.sameTrace`, provider `GrassmannianYangyang.Provider.sameTrace`): **PASS** (unconditional).

## Reviewer provenance

- Agent/model/effort: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Dispatch: ctx_6db41a40c01f; Task: task_96614b4dfa42; terminal handle: structworker_51260348-10b1-4a4c-bb0b-8cb3603ab065.
- Independence: I authored nothing in the geodesics package and contributed no proof material.
- Date: 2026-12-14.

## Reviewed candidate and file hashes

Candidate commit:
a6d29efa4e7ea870a74238469e66809f00ba2c6a

The three reviewed Lean/node files are identical between the candidate and main HEAD (`git diff --stat a6d29efa HEAD` on them is empty) and have no uncommitted changes.

```
commit a6d29efa4e7ea870a74238469e66809f00ba2c6a
sha256 c14358282e63b34b2788cf4abca1311b451f8a1e04fae2d75b704a8314831b48  blueprint/nodes/GE-S5-shrink.md
sha256 a379c40419cfa5fe24c3ca9da1e17a0d35025960adea50e2b4abab3a13a99d23  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SameTrace.lean
sha256 5e8f1a0c48081d5ff4151d18c5f267adbbaa7088dd5d509f7812ed767d4cc97a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SameTrace.lean
sha256 02fdf804e6471ab04d7436f281715146bbb94133a50833c7d9497bb1e9456e3f  campaign/reviews/geodesics-shrink-integration.json
sha256 45b245c79822b295624cfe978e4ed002f3cfd7e1eb63def5c6f20025d3247ce4  campaign/reviews/geodesics-shrink-expansion-v1.md
sha256 b7c29dc1864be86e2f055526f29d83da1439e05bb0c12405437654572f9f4741  overleaf/sections/05-selection.tex
sha256 e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex
sha256 6801e47d9fccb6686114af7a0e7dd9ae9c5e71eec692d8cdd716997582759f1d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MinimizingPeriod.lean
sha256 a030f90949b2fef9300eb713e99c1aa36acbb4f05b06cdc4d25569340db381f0  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Represents.lean
```

(computed by: campaign_ops.py receipt-hashes --commit a6d29efa4e7ea870a74238469e66809f00ba2c6a on the paths above)

Integration manifest `campaign/reviews/geodesics-shrink-integration.json` reports verdict PASS with `lean` = `proved` for GE-S5-shrink and `conditional_on` empty. I reused it and did not repeat its checks.

## Finding-by-finding review

### (1) Source fidelity

- Source `overleaf/sections/05-selection.tex:12` (lem:nondegenerate) says that for g in O each nontrivial free homotopy class has a unique closed geodesic up to reparametrization. `paper/sections/05-selection.tex:41-48` proves the uniqueness part: both representatives have the same length by Lemma 5.1; if the traces differ, a bump f>=0 placed away from the second trace gives a metric e^{-2 eps f} g still in O for which the second curve stays a geodesic of the same length and the first is a shorter competitor, which contradicts Lemma 5.1.
- Frozen `GrassmannianYangyang.sameTrace` takes `g ∈ interior {k | NoConjugatePoints k}` (O), `δ ≠ 1` (nontrivial class), two marked orbits with `Represents g δ` (unoriented class, as the node's conventions require), and concludes `γ.period = β.period ∧ range (g.traversal γ) = range (g.traversal β)`. That is exactly "equal periods and traces", the uniqueness-up-to-reparametrization content the source argument proves, with marked periods keeping their powers. The statement already passed its independent statement review (geodesics-bridges-statement-v1), and the expansion passed in geodesics-shrink-expansion-v1.md. I agree with both.
- The node's four expanded steps match the source paragraph: equal lengths via GE-L5.1 in both directions, a separating bump, the second orbit preserved under the conformal change, and a strict shortening contradiction. The Lean proof follows them one-to-one.
- Note (not a defect): `hd : δ ≠ 1` is never used in the proof (`let _ := hd`). The argument does not need it because a `MarkedOrbit` has positive period, but the hypothesis faithfully mirrors the source's "nontrivial class".

### (2) Proof route and API (msg_54c1f3f45341)

- Direct imports of `Provider/Paper/SameTrace.lean` are the eight frozen statement-input modules, `GrassmannianYangyang.Frozen.Paper.MinimizingPeriod` (GE-L5.1), `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Conformal`, `Mathlib.Geometry.Manifold.PartitionOfUnity`, `TauCeti.Geometry.Manifold.Riemannian.ArcLength` and `TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length`. None of these is `Paper.Section05.Lemma_5_2.*` or `Paper.Section05.Lemma_5_1.Proof`. `Conformal.lean` imports only `Geodesic.MetricDependence` and the TauCeti conformal bundle file. The GE-L5.1 provider imports `Geodesic.LengthLift` and TauCeti covering files, not the Paper tree.
- `same_period` is adapted as `period_le_of_represents_unoriented` / `same_period_unoriented`. It splits on the orientation of the first orbit, builds an aligned competitor from the second orbit's traversal (reversed by `s ↦ 1 - s` via `hasMonodromy_rev` when the monodromy is δ⁻¹), and applies `GrassmannianYangyang.minimizingPeriod` at δ or δ⁻¹. Lengths are compared through `ENNReal.ofReal` with nonnegative periods. This matches Step 1.
- `trace_subset` and `traversal_lt_of_shrink` are adapted as `trace_subset_unoriented` with `conformal_integral_lt_one`. A smooth f with values in [0,1] is taken that equals 0 on a neighbourhood of the closed set range(traversal β) (`isClosed_range_traversal`) and equals 1 at the excess point x. With s<0 small, `g.conformal (s • f)` (inner product scaled by exp(2 s f), i.e. e^{-2 eps f} g with eps=-s) stays in N by `g.continuous_conformal_ray` and the interior hypothesis. The aligned competitor from γ has h-length `γ.period * ∫ exp(s f(c))`, which is strictly below `γ.period`. That contradicts `minimizingPeriod` at h for the preserved orbit `a`, whose period equals β.period, which equals γ.period. The contradiction uses a pointwise strict inequality at one t ∈ [0,1] together with continuity (`integral_lt_integral_of_continuousOn_of_le_of_exists_lt`), which covers the seam-point case the node mentions.
- `conformal_same_orbit` is adapted as `conformal_same_orbit_aux`. When u and its derivative vanish along the β-orbit, the h-flow from the same unit vector agrees with the g-flow (`metricSprayFlow_eq`, `metricSpray_rescale`). This gives an h-marked orbit with the same period and traversal, so `Represents` transfers with the same deck element (`htrav`).
- The two-sided inclusion and period equality are assembled in `Provider.sameTrace`. The frozen `sameTrace` body only links the provider (the manifest's freeze-to-current check lists the permitted module changes "imports its provider" and "body links the provider").
- Every frozen input the proof cites states the case it uses: `minimizingPeriod` takes oriented `g.represents δ γ` plus a piecewise-C¹ competitor with monodromy δ and concludes `ENNReal.ofReal γ.period ≤ g.loopLength c`. `Represents` is literally `g.represents δ γ ∨ g.represents δ⁻¹ γ`. `conformalFamily` is `g.conformal (∑ i, t i • f i)`. The provider uses `g.conformal` directly, consistent with this definition.

### (3) Axioms

Command (single-module elaboration against existing oleans, no lake build):
`lake env lean $TMPDIR/ax.lean` from `formalization_Yangyang/`, exit 0, log `formalization_Yangyang/.lake/logs/shrink-acceptance-axioms.log`:

```
'GrassmannianYangyang.sameTrace' depends on axioms: [propext, Classical.choice, Quot.sound]
'GrassmannianYangyang.Provider.sameTrace' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Unconditional; no external stubs.

### (4) Names

From inside `formalization_Yangyang/`:
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-shrink.md` gave `OK check-names: 1 file(s), 33 distinct name(s), 33 found in sources, 0 by Lean probe, 0 unresolved`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-shrink-expansion-v1.md` gave `OK check-names: 1 file(s), 15 distinct name(s), 15 found in sources, 0 by Lean probe, 0 unresolved`.
- Running it with no file argument is rejected by argparse (`--check-names: expected at least one argument`), so I passed the cited files explicitly.

### Chronology

Commits on the node, frozen and provider files:
- Freeze, 2026-12-13 20:22:
47ba6a9be5304724f452be0eb7bb28455d587301
- Expansion, 2026-12-14 01:18:
48e2bd6b0
- Provider added, 2026-12-14 02:38:
81f70a4bd
- Node linked to the provider, 2026-12-14 02:40:
e76900b41

The provider postdates the freeze, which agrees with the manifest's provider-chronology check.

## Not checked

- I did not run lake build, a full rebuild or a global axiom audit (excluded by the Task). The axiom result relies on the existing oleans dated 2026-12-14 02:38-02:39.
- I did not re-verify the statement of GE-L5.1 against the source (that node is already accepted) or the upstream library lemmas (`metricSprayFlow_eq`, `metricSpray_rescale`, `continuous_conformal_ray`) beyond their use here.
- I did not repeat the mechanical checks recorded in the integration manifest.
