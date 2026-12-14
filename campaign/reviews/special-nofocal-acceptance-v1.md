# Acceptance Review: `GE-S6-nofocal` (`special`, v1)

## Provenance

- **Reviewer identity (Review log):** `ctx_35606bf60a65`
- **Agent / model / effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Role / stage:** `reviewer` / `acceptance`
- **Package:** `special`
- **Target:** `GE-S6-nofocal` (`GrassmannianYangyang.noFocalApproximation`)
- **Review Task / Dispatch:** `task_b8a12bfbc5df` / `ctx_35606bf60a65`
- **Terminal handle:** `structworker_9eeb3fd5-a745-4960-b790-2ef0f6179da7`
- **Orca session:** `orca_session_id:0749b8ac-ae9e-43de-bab3-d72c2e65fda9`
- **Source Lead 6 Task / Dispatch:** `task_0ea9d6c105ee` / `ctx_e7f43c5d0ffd` (Run `run:run_458a0e90ef7b`)
- **Date:** `2026-12-14`
- **Independence:** Authored nothing in `special` (recorded authors/contributors: `codex`).

## Reviewed Candidate and Receipts

- **Candidate commit:** `dc5b715c97ef640bc89f3fae03214c62e9fd3de0` (`Record linked integration for no-focal approximation`, on `formalize-thm11`, contained in `HEAD` `c1b2d2113830b6e042c1cc9475c008914f4403de`).
- **Canonical link commit:** `47c66cfaa916098ebbf432f1600c9f2fb6bc912e` (`a345`).
- **Provider commit:** `31b6c44e57b0b48f55651089b15bc5ef288d3155`.
- **Proof-input metadata commit:** `e56af804559acdbffbf21ff657e7eec1fb042d0e` (`a343`).
- **Freeze commit:** `86833e2ec043aec12d23d176135b928d5ce24369` (fingerprint `n1:00000000fd1af32c`).
- Working tree matches `dc5b715c97ef640bc89f3fae03214c62e9fd3de0` on `GE-S6-nofocal.md`, `Frozen/Paper/NoFocalApproximation.lean`, `Provider/Paper/NoFocalApproximation.lean`, and `special-nofocal-integration-v1.json` (`git diff` empty before Review log append).

Hashes verified via `campaign_ops.py receipt-hashes --commit dc5b715c97ef640bc89f3fae03214c62e9fd3de0 ...`:

```text
commit dc5b715c97ef640bc89f3fae03214c62e9fd3de0
sha256 6504a5e27a6bfd01394c53ff50f3c1b7ef22fa87dc0881b8eca5d09f0e5e7583  blueprint/nodes/GE-S6-nofocal.md
sha256 4cab933103aeb54f09a917dd013d2b4fdc6a850d93538f3d799c39644b977a71  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NoFocalApproximation.lean
sha256 ccfef5e3ceddd4aa0d1d108c06b460a5a602487e9cf978165055f284deb5ad20  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/NoFocalApproximation.lean
sha256 88a95b484137ce3ed5a1b995e9d6220a058ade3d9a7cbe0ba097a834f066e903  campaign/reviews/special-nofocal-integration-v1.json
sha256 33dce9b1f8d07feb05af7d971c5e017c2f22724ee6c24e7b3eaadb304d9cac48  campaign/reviews/special-fibres-statement-v1.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
sha256 f50e48af9026221f8d399dc879d3805c993af315cf05647f3023f7a29e5c812a  formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean
```

## Reused Integration Evidence and Name Checks

- **Scoped linked integration manifest:** `campaign/reviews/special-nofocal-integration-v1.json` (SHA-256 `88a95b484137ce3ed5a1b995e9d6220a058ade3d9a7cbe0ba097a834f066e903`, `verdict: PASS`, `linters: true`, `build: false`). Confirmed `status`, `node-gates`, `lean` (`proved`), `fingerprints` (`n1:00000000fd1af32c`), `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, and `config-pins` all `PASS`.
- **Division-by-zero caveat:** Inspected `Frozen/Paper/NoFocalApproximation.lean:38`; division occurs only in `g.scalarCurvature (...) / 2` (constant denominator `2 ≠ 0`).
- **Cited evidence `check_blueprint.py --check-names`:**
  ```text
  OK ../blueprint/nodes/GE-S6-nofocal.md: 6 name(s) resolved, 0 unresolved
  OK ../campaign/reviews/special-fibres-statement-v1.md: 7 name(s) resolved, 0 unresolved
  OK ../campaign/reviews/special-nofocal-integration-v1.json: 0 name(s) resolved, 0 unresolved
  OK check-names: 3 file(s), 10 distinct name(s), 10 found in sources, 0 by Lean probe, 0 unresolved
  ```

## Conditional Closure (External Stubs)

`GE-S6-nofocal` is **conditional on exactly 5 external stubs** (and is accepted as conditional on them, never complete or audited while any remains):

1. `GE-X-GR-countable` (`GrassmannianYangyang.externalGRCountable`, `external: true`, `statement-frozen`, owner + independent statement review pass)
2. `GE-X-GR-model` (`GrassmannianYangyang.externalGRModel`, `external: true`, `statement-frozen`, owner + independent statement review pass)
3. `GE-X-GR-spec` (`GrassmannianYangyang.externalGRSpec`, `external: true`, `statement-frozen`, owner + independent statement review pass)
4. `GE-X-GR-strip` (`GrassmannianYangyang.externalGRStrip`, `external: true`, `statement-frozen`, owner + independent statement review pass)
5. `GE-X-liouville` (`GrassmannianYangyang.externalLiouville`, `external: true`, `statement-frozen`, independent statement review pass)

Confirmed each is a registered `external: true` transitive input with faithful source statement and no other `sorry`, `admit`, or custom axiom occurs in `GE-S6-nofocal`'s modules (`holes` PASS).

## Mathematical, Source, and Lean Audit

### 1. Statement and Source Fidelity
- Matches `paper/sections/01-introduction.tex:119-123` and `paper/sections/06-conclusion.tex:48-106` (specifically lines 100–106).
- `GrassmannianYangyang.noFocalApproximation` assumes a closed, connected, smooth 2-manifold (`CompactSpace`, `T2Space`, `SecondCountableTopology`, `ConnectedSpace`, `finrank ℝ B = 2`) with no orientability restriction, `surfaceEuler B M < 0`, and the 2D scalar Jacobi no-focal condition (`j'' + (Scal/2) j = 0`, `j 0 = 0`, `j' 0 ≠ 0` implies `j t * j' t > 0` for `t > 0`).
- Concludes existence of a single sequence `a : ℕ → MarkedOrbit g` whose `orbitProbability (a n)` and `symmetrizedOrbit (reversal g) (a n)` both converge weakly to `liouville g`.
- Matches the upstream projection interface in `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:23-31` (GrassmannianEquidistribution.projectedEquidistributed_of_individual), where `MarkedOrbit g` is `(geodesicFlow g).PeriodicTrajectory` and `symmetrizedOrbit (reversal g) (a n)` feeds directly into the hypothesis `h : Tendsto (fun j ↦ symmetrizedOrbit R (γ j)) atTop (𝓝 m)`.

### 2. Oriented Case (`noFocal_approximation_oriented`)
- **Fixed strip quotient:** Uses `auxiliaryHyperbolicModel x₀ h` (`GE-S4-hyp`) to obtain the open-disk covering `p : ℂ → M` (`hp`, `hs`), then invokes `stripQuotient g p hp hs h ho hn` (`GE-S6-quotient`) once and holds `(X, mX, cX, ψ, q)` fixed throughout.
- **Simultaneous tests on dense finite prefixes and weak limits:** Chooses a countable dense sequence `F : ℕ → C(X, ℝ)` via `TopologicalSpace.exists_dense_seq`. At stage `n`, applies `quotientSpecification` (`GE-S6-spec`) to `(F 0, ..., F n)` with tolerance `1 / (n + 1)` and uses `hmove` from `periodicFibreLift` (`GE-S6-lift`) to build `b n : ψ.PeriodicTrajectory`. `tendsto_probability_of_dense_tests` extends convergence on `F` to weak convergence of probabilities to `ν := (liouville g).map q` via an `ε / 3` triangle argument.
- **Same-period lift and probability pushforward:** Uses `hlift` from `periodicFibreLift` (`GE-S6-lift`, fed the exact interval dichotomy `hInterval` from `stripQuotient`) to lift each `(b n).point` to `a n : MarkedOrbit g` with `q (a n).point = (b n).point`, unchanged period `(a n).period = (b n).period`, and nonstationarity inherited via `hflow`. `map_periodic_probability` proves `(orbitProbability (a n)).map q = orbitProbability (b n)` by testing against bounded continuous functions via `integral_map_probability` and `integral_orbitProbability`.
- **Uniqueness of the Liouville lift & convergence by compactness:** `nullFibres` (`GE-S6-null`) supplies `hN : MeasurableSet N` and `hnull : (liouville g).map q N = 0` for `N := {y | ¬(q ⁻¹' {y}).Subsingleton}`. `probability_eq_of_map_eq_on_singletons` proves any `μ : ProbabilityMeasure S` with `μ.map q = (liouville g).map q` equals `liouville g` by `ext_of_generate_finite` on closed sets `F` (using `F ⊆ q ⁻¹' (q '' F) ⊆ F ∪ q ⁻¹' N` and compactness of `F` to make `q '' F` closed). `tendsto_of_singleton_fibre` uses compactness of `ProbabilityMeasure S` (Prokhorov on compact metrizable `S`) and T2-ness of `ProbabilityMeasure X` to conclude `Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g))`.

### 3. Nonorientable Case (`noFocal_orientationCover_euler`, `noFocal_approximation_nonorientable`) and Symmetrization (`noFocalApproximation`)
- **Connected orientation cover & doubled Euler characteristic:** For `¬ Orientable IB M`, constructs `ConnectedSpace`, `CompactSpace`, `SecondCountableTopology`, and `Orientable` on `OrientationCover IB M`. `noFocal_orientationCover_euler` lifts `M` to `ULift M`, verifies the 2-sheeted covering map, and applies `eulerChar_eq_mul_of_isCoveringMap` to obtain `surfaceEuler B Mc = 2 * surfaceEuler B M < 0`.
- **Scalar curvature & time transport:** `hcurv` transports scalar curvature via `g.scalarCurvature_pullback_of_isInvertible`, and `hflow` intertwines the geodesic flows with identical time parameter via `UnitTangent.directionMap_flow (projection_isometry g)`, transporting the no-focal Jacobi ODE verbatim upstairs.
- **Orbit projection & Liouville pushforward (`GE-L2.2`):** Projects each upstairs `a n : MarkedOrbit gu` via `sphereProjection g` with unchanged period `a n.period`, proves `(orbitProbability (a n)).map sphereProj = orbitProbability (b n)` via `map_periodic_probability`, and identifies `(liouville gu).map sphereProj = liouville g` using the 4th conjunct `(orientationDoubleCover g).2.2.2.1` of `GE-L2.2` (verified against `OrientationDoubleCover.lean:45` and `OrientationCover.lean:38-39`).
- **Symmetrization of the same sequence:** Applies continuous pushforward by `reversal g` together with `g.liouville_reverse` and `integral_midpointProbability` to prove `Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g))` for the exact same sequence `a`.

### 4. Metadata (`a343`), Chronology, and Lean Correspondence
- **Proof-input metadata (`e56af804559a`, `a343`):** Adding `GE-D1-admissible`, `GE-D1-area`, `GE-D1-normal`, and `GE-D2-cover` to `GE-S6-nofocal.md`'s `proof_inputs` accurately reflects the frozen dependencies in the type of `GE-L2.2` (`OrientationDoubleCover.lean`), all 4 of which are `accepted` (v1).
- **Provider chronology:** Verified via `git log --stat`: freeze `86833e2ec043` (10:30:01) strictly precedes provider creation `31b6c44e57b0` (15:19:47), metadata `e56af804559a` (15:20:30), link `47c66cfaa916` (15:26:11), and integration manifest `dc5b715c97ef`.
- **Lean correspondence:** `## Lean correspondence` in `GE-S6-nofocal.md` accurately describes the Lean proof route (closed-set uniqueness + compact-domain singleton-fibre convergence, orientation cover Euler doubling and flow/curvature transport, `GE-L2.2`, symmetrization, and relation to GrassmannianEquidistribution.projectedEquidistributed_of_individual). Non-blocking note: `## Proof` Step 3 sketches uniqueness via max/min bounded Borel functions on fibres, whereas the Lean proof uses the cleaner closed-set π-system route documented in `## Lean correspondence`.

## Verdict

| Node | Declaration | Verdict | Conditional on external stubs |
| --- | --- | --- | --- |
| `GE-S6-nofocal` | `GrassmannianYangyang.noFocalApproximation` | **PASS** | `GE-X-GR-countable`, `GE-X-GR-model`, `GE-X-GR-spec`, `GE-X-GR-strip`, `GE-X-liouville` |

## What Was Not Checked

- No Lake build or remote verification run was executed (reused committed scoped integration evidence `campaign/reviews/special-nofocal-integration-v1.json`).
- Did not re-audit the internal proof bodies of already-accepted/audited inputs (`GE-S4-hyp`, `GE-S6-quotient`, `GE-S6-spec`, `GE-S6-lift`, `GE-S6-null`, `GE-L2.2`) or re-read external PDFs beyond the registered external stub nodes.
