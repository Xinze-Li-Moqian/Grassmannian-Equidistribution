# Acceptance review: GE-S3-hyper v1 (density)

## Reviewer and provenance

- Reviewer identity: `ctx_12f56872a20d` (Dispatch). Orca session `e495566f-11f6-4a66-ab20-80e4a506c1eb`, Task `task_14dfadd5be0b`, review Run `run_e20c634ce13c`.
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Independence: I authored nothing in the density package. The recorded authors are Codex and Antigravity sessions only.
- Assigning lead: Lead 4 (codex/gpt-6.2-sol/high), Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338`, paper Run `run_cef001381d97`.
- Date: 2026-12-14.

## Verdict

**GE-S3-hyper: PASS, conditional on exactly one external stub: GE-X-symplecticReturn.** The node is proved modulo that cited result, which is frozen as `by sorry`. It is not complete and it cannot be audited while that stub remains.

## Candidate and hashes

Reviewed candidate commit:

49f19756d1a9131e05903c17b7700a3caf3f8c88

These hashes come from `campaign_ops.py receipt-hashes --commit 49f19756d1a9131e05903c17b7700a3caf3f8c88 ...`:

| Path | sha256 at candidate |
| --- | --- |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NearbyHyperbolic.lean` | `599b6eb4d5c544f4edd28f4355116ca32f6c3326f7eca9b977a30e9b18d8be40` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NearbyHyperbolic.lean` | `b5e9774e29244c7bda3957493ffd8f4ab02557ca8fcd33ad61b8d0b88f4a5bee` |
| `blueprint/nodes/GE-S3-hyper.md` | `842a24bcfc406fd2e2c4744d9ca9a6bd9bf93d4c2b61969ff00d901ff8daa150` |
| `formalization_Yangyang/GrassmannianYangyang.lean` | `e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2` |
| `formalization_Yangyang/lean-toolchain` | `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24` |
| `formalization_Yangyang/lakefile.toml` | `68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3` |
| `formalization_Yangyang/lake-manifest.json` | `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44` |
| `formalization.json` | `75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3` |
| `campaign/reviews/density-statement-v2.md` | `43927f997b8b68b268451c1b3bfc6afcff82df2f30ca6a46788a239f65f76a17` |
| `campaign/reviews/density-expansion-dynamics-ports-v1.md` | `6c48894ea410e38ba6dec5d3693c6feb9ac5beb96403ab425b1363ac5347f56f` |
| `campaign/reviews/density-hyper-sketch.md` | `b1ac530c417390509e71cfbe13699a92e1251538cb57a8eafa944f3cfb6a1e03` |
| `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean` | `59c17216a0bf364c8c88db0830e5743cb366b6f68ce7b4edaae8ebe858db6f20` |
| `campaign/reviews/density-hyper-integration.json` | `9d41a8bab88c62a3485e136862910a077d1e6c3f8ef54426ff55420472f3fe9f` |
| `paper/main.pdf` | `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4` |
| `blueprint/nodes/GE-P3.5.md` | `7fe853e0ee3ee6c5be8b1c4245bb6400f5a838297ff5b17cae5be92abf7da53b` |

None of the node, frozen, provider or manifest paths has uncommitted changes in the main checkout (`git status --porcelain` printed nothing for them).

## Integration manifest (`campaign/reviews/density-hyper-integration.json`)

I checked every row against the candidate blobs and the commit graph.

- **file-hashes:** All 13 recorded sha256 values (2 modules, 1 node, 1 root, 3 pins, 1 config, 3 evidence files, 1 mentioned file) equal the receipt-hashes values above.
- **Manifest commits:** The top-level `commit` is 5620cec6 and the file-hashes `details.commit` is 2a450785. `git diff --stat 2a450785e 49f19756d` touches only this manifest and `lead-3-orbit-persistence-integration.json`. So no recorded blob differs between the two commits or the candidate. The two values differ because a concurrent Lead 3 commit landed during the run. This is harmless here.
- **Refresh at the candidate:** Compared with 2a450785, the candidate's own change only updates timestamps and log paths, the two commits above, and the sketch sha256 (`ce3dafb2…` became `b1ac530c…`, the corrected provider credit). No check status changed.
- **source-provenance:** `paper/main.pdf` matches the recorded `f8e3c191…`, which is also the inventory value.
- **fingerprints:** GE-S3-hyper is recorded as `n1:000000005d4b43e4`, which equals the node front matter.
- **importers:** GE-P3.5 is recorded as `n1:00000000be9e3482`. My rerun of `check_blueprint.py --root ../blueprint --lean GE-P3.5 --no-build --json` (exit 0, `formalization_Yangyang/.lake/logs/claude-hyper-acceptance-p35.json`) reports `lean_fingerprint`, `lean.fingerprint` and `lean.native_fingerprint` all `n1:00000000be9e3482`. The importer fingerprint is unchanged.
- **freeze-to-current:** The freeze commit is 737e20aa. `git diff 737e20aa3 HEAD` on the frozen module shows only two changes: the added `import GrassmannianYangyang.Provider.Paper.NearbyHyperbolic` and `by sorry` replaced by `Provider.nearbyHyperbolic g hj a b hb hc hn U hu`. The binders and the conclusion are byte-identical, so the frozen signature is unchanged.
- **review-chronology** and **provider-chronology:** Confirmed below.
- **holes:** The provider contains no `sorry`, `admit` or `axiom` (grep found none).
- **config-pins:** These match the pin hashes above.
- **Rows not re-derived:** I did not rerun the quality, joint-import and import-closure rows; I relied on the manifest for them. The import-closure note says that neither module is reached from the `GrassmannianYangyang` root. That is a known integration item, not a defect of this node.

The raw manifest verdict is PASS, and I found no row that contradicts the candidate.

## Chronology

These are commit dates (`git log --date=iso-strict`). Each earlier commit is an ancestor of the provider commit (`git merge-base --is-ancestor`).

1. The statement review verdict (ctx_139ee486ebd4, PASS) was committed at 2026-12-13T20:06:28-05:00:

776aafe4e4207a3fb7a345e83e4205ec5a7bdd23

2. The freeze was committed at 20:11:44-05:00:

737e20aa34f144b81103bee1f4248181e65047d7

3. The hard expansion review (ctx_a8e9ef54f790, launched 2026-12-14T01:55:10Z, after the freeze) recorded an explicit **PASS** row for GE-S3-hyper (§3 of that report). It was committed at 21:01:20-05:00:

b6898eb2c4e22289debd025c94572d5f344f542d

4. The provider was first added at 21:57:21-05:00, after both the freeze and the expansion PASS:

46c8e78807ef6b119c12a4b0cbaa9804317a43a2

5. The link commit (frozen body linked, proof edge GE-S3-select removed, status set to formalized) is:

d426850f4411baacbc21537129410fbdcca2faa2

The provider file has no later commits. Its blob `b5e9774e…` is the same in the baseline sketch receipt (candidate 9ba55cef) and at the reviewed candidate. No provider or helper Lean predates the freeze.

## Mechanical receipts (single files, one Lean process each, logs under `formalization_Yangyang/.lake/logs/`)

- `lake env python3 check_blueprint.py --root ../blueprint --lean GE-S3-hyper --no-build` exited 0 (log `claude-hyper-acceptance-check.log`). It printed: `OK   GE-S3-hyper: proved, conditional on external stub(s) GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete)`.
- `lake env lean GrassmannianYangyang/Frozen/Paper/NearbyHyperbolic.lean` exited 0 with empty output (log `claude-hyper-acceptance-frozen.log`).
- `lake env lean .lake/logs/ClaudeHyperAcceptanceAxioms.lean` exited 0 (log `claude-hyper-acceptance-axioms.log`). Its `#print axioms` gives `[propext, sorryAx, Classical.choice, Quot.sound]` for both `GrassmannianYangyang.nearbyHyperbolic` and `GrassmannianYangyang.Provider.nearbyHyperbolic`. `sorryAx` comes only from the external stub, as the checker's conditional computation shows. This matches the baseline preview in `density-hyper-sketch.md`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/density-hyper-sketch.md` printed `OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`. That is identical to the line quoted in the sketch report. The check-names result for this report is given at its end.

## Findings, point by point

### 1. Source fidelity of the frozen statement: PASS

The source is paper/sections/03-conjugate-points.tex:216–243. It fixes a periodic unit vector z and a compactly supported test f with negative Jacobi index. If z is hyperbolic it is marked. Otherwise the proof chooses "a hyperbolic periodic point on the disk close enough to z for the same index inequality to hold".

The frozen `nearbyHyperbolic` takes the following hypotheses:
- `GenericJets g`, the selected generic metric;
- `a : MarkedOrbit g`;
- a smooth compactly supported `b` with `normalIndex g a.point b < 0`;
- an arbitrary `U ∈ 𝓝 a.point`.

It returns `c : MarkedOrbit g` with `c.point ∈ U`, `HyperbolicReturn c.point c.period` and `normalIndex g c.point b < 0` for the same `b`.

The statement concerns only the fixed metric. The source's joint (g₀, z) neighborhood is used later in the proof of prop:density and is supplied here through GE-S2-persist. `HyperbolicReturn p T` unfolds to `∀ z, HasMultiplier p T z → ‖z‖ ≠ 1`. The statement and conventions prose match the Lean. This agrees with the independent statement PASS.

### 2. Preservation of the fixed strict negative test: PASS

`normalIndexPersistence g` gives, at `(g, a.point)`, eventual negativity of `normalIndex p.1 (radial g p.1 p.2) b` in the chart-C² × sphere topology. The provider pulls this back along the continuous map `z ↦ (g, z)`. It then rewrites with `SmoothMetric.radial_self` (the radial map of g to itself is the identity homeomorphism) to get `∀ᶠ z in 𝓝 a.point, normalIndex g z b < 0`. Finally it intersects with U to form `V`.

The same `b` is used throughout and is never re-chosen. This matches node Step 1 and the source sentence "Keep [a,b] and f fixed".

### 3. Prime-return dichotomy: PASS

The prime mark `a0` has the same point, period `minimalPeriod a.point`, and positivity from `minimalPeriod_pos_iff` using `a.period_pos` and `a.apply_period`.

`simpleReturns_spectrum g hj.1` applies because the first conjunct of `GenericJets` is `SimpleReturns`. It gives the root-of-unity exclusion `hroot a0` and the alternative "all multipliers off the unit circle" or "irrationally elliptic". I checked the frozen statement of GE-S2-spectrum, which states exactly this case.

- **Hyperbolic branch:** The result is `a0` itself. Its point is `a.point ∈ U` and its test value is `hn`, the identical expression. This is correct.
- **Elliptic branch:** The second conjunct of `GenericJets` is applied at `a0` with the `im ≠ 0 ∧ ‖z‖ = 1` part of the elliptic alternative. It yields the disk witness `SymplecticDiskReturn`, `β.det ≠ 0` and the `FlatJetThree` twist jet. All of these are fields of the paper-layer `GenericJets` definition.

This matches the source's "local return near the prime period" (the provider passes `hp := rfl` to `diskCycle`).

### 4. Twist coefficient conversion: PASS

The jet model is `exp(2πi(α + β₀₀|z|²)) z`. GE-L3-local takes `exp(i(a + b|z|²/2)) z`. The provider sets `a = 2πα` and `b = 4πβ₀₀`. Then b/2 = 2πβ₀₀, so the two models agree. The local step proving the model equality uses `push_cast; ring`.

`b ≠ 0` follows from `Matrix.det_fin_one` and positivity of 4π. This is the node's "dimension-one center block, determinant equals the coefficient". `FlatJetThree` together with ContDiff of order 3 of `F - model` near 0 gives the vanishing of the iterated derivatives of orders 0–3. The helper `iteratedFDeriv_eq_zero_of_flatJetThree` proves this, which is exactly the `hj` hypothesis of GE-L3-local.

The irrationality hypothesis `exp(i n a) ≠ 1` is derived honestly, not assumed. First, the n = 1 conclusion of `diskCycle` at x = 0 makes `exp(i a)`, the eigenvalue of `DF(0) = exp(i a)·id`, a multiplier of the prime mark. Then `hroot` excludes it as a root of unity, using `exp(i a)^n = exp(i n a)`.

### 5. Cycle nondegeneracy: PASS

For every closing cycle inside `D`, `diskCycle` gives `NondegenerateReturn z T`, the multiplier ↔ eigenvalue equivalence for `DF^n`, `0 < T` and the closing identity.

The helper `det_sub_one_ne_zero_of_not_hasEigenvalue_one` turns "1 is not an eigenvalue of the complexification" into `det(DF^n(x) − 1) ≠ 0`. It goes through the real kernel, the real characteristic polynomial and `LinearMap.charpoly_baseChange`. This is the hypothesis of GE-L3-local.

`D` is chosen open, inside the GE-S3-disk neighborhood and inside the germ where F is smooth with Jacobian determinant 1. The determinant comes from the area identity in `SymplecticDiskReturn` via `Elliptic.PreservesAreaAt.det`. So every hypothesis of `localHyperbolicCycle` is met.

### 6. Hyperbolicity transfer through the full positive hit-time sum: PASS

`localHyperbolicCycle` is applied with the target `(e.slice ∘ L)⁻¹' V`. This set is a neighborhood of 0 by `e.slice_tendsto`. The call returns q, x and the whole cycle in the target, with |trace DF^q(x)| > 2.

The new mark is ⟨e.slice(L x), T = Σ_{j<q} δ(F^j x), 0 < T, closing, nonstationary⟩. Here `0 < T` and the closing identity are the first two conclusions of `diskCycle`. `exists_flow_ne` gives the nonstationary field.

Hyperbolicity comes from the trace clause of `diskCycle` evaluated at that same T. Membership in V, and hence both `c.point ∈ U` and the strict test, comes from the j = 0 iterate.

This is exactly the source's "derivative of a closing iterate represents the linearized flow … at the sum of the return times …; a hyperbolic cycle gives a hyperbolic flow orbit". The frozen statement does not require T to be the prime period, so the source's remark that T is a multiple of the prime period is needed only through GE-S3-disk.

### 7. Proof scope after removal of the GE-S3-select edge: PASS

The provider never references `selectPrimeMark` or any selection result (grep for `select` in the provider finds nothing). The frozen statement already takes the generic data `hj` and the mark `a` as hypotheses, so the selection theorem belongs to the consumer GE-P3.5, not to this step.

The current proof inputs are GE-S3-disk, GE-L3-local, GE-S2-persist, GE-S2-spectrum, GE-D1-reverse and GE-D2-radial. Each frozen input that the proof cites states the exact case used:
- GE-S3-disk: the prime-period hypothesis `hp` and the closing clauses;
- GE-L3-local: the normal form, the irrationality clause, the open D and the U-version conclusion;
- GE-S2-persist: the first conjunct;
- GE-S2-spectrum: the dichotomy and the root-of-unity exclusion;
- GE-D2-radial: `radial_self`.

GE-S3-disk, GE-L3-local and GE-S2-spectrum carry acceptance PASS lines, and GE-S2-persist is audited.

**Observation (non-blocking):** The provider does not use GE-D1-reverse directly. The `reversal` constant enters only because the third conjunct of the GE-S2-persist statement mentions it, which is presumably why the checker counts the edge as used. It does no harm, but the edge is not a mathematical input of this step's argument.

### 8. External stub: PASS (list is exact)

The checker lists exactly GE-X-symplecticReturn, which is `external: true` and has a statement-review PASS (ctx_3541524a39d7, `dynamics-symplectic-return-statement-v3.md`). The axiom footprint contains `sorryAx` and no other non-standard axiom. The provider and frozen modules contain no `sorry` of their own. The stub enters transitively through the GE-S3-disk provider stack, via `Library.Dynamics.SymplecticFlowBox`, which imports `Frozen.Paper.ExternalSymplecticReturn`.

I spot-read the frozen stub. It states the Contreras §2 pp. 766–767 local return construction: the section tangent to ker λ_θ, differentiable return time δ with δ(0) = a, a local inverse pair (P, Q), preservation of dλ by D₀P, and the Jacobi-field identity. Its hypotheses are a closed surface and a periodic trajectory, with no genericity. This agrees with the quoted source text.

### 9. Lean correspondence and node prose: PASS

The node's three steps describe the provider faithfully, and each of the node's specific claims has a matching line in the Lean: "prime mark keeps U and index", "determinant is that coefficient", "b = 4πβ ≠ 0", "hit derivative represents a multiplier at the prime mark".

The legacy file `formalization/.../Proposition_3_5/Hyperbolic.lean` is named only as the porting source. I did not diff the port against it line by line.

## Not checked

- I did not run a full build, `remote_verify.py` or a global axiom audit. I did not rebuild upstream oleans: the frozen file was compiled against the existing `.lake/build` oleans of the provider and its imports, which are dated 2026-12-14 06:32, after the last source change of either file.
- I did not rerun the quality, linter, joint-import or import-closure rows of the integration manifest.
- I did not independently re-review the source fidelity of GE-X-symplecticReturn against the Contreras PDF beyond the spot-read above. I relied on its v3 statement PASS for that.
- I did not re-review the proofs of the upstream inputs (GE-S3-disk, GE-L3-local, GE-S2-persist, GE-S2-spectrum). I relied on their recorded acceptance or audit status.
- I did not search TauCeti or Mathlib, because no external name in this review needed it.
- Consumer GE-P3.5 is sketched and was not reviewed; only its importer fingerprint was checked.

## check-names for this report

`lake env python3 check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/density-hyper-acceptance-v1.md` is run from the formalization_Yangyang directory. It printed `OK check-names: 1 file(s), 26 distinct name(s), 26 found in sources, 0 by Lean probe, 0 unresolved`. `campaign_ops.py check-receipt` on this report found 0 mismatches.
