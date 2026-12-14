# Statement Review: `special` (rigidity batch v1)

## Provenance

- **Report path:** `campaign/reviews/special-rigidity-statement-v1.md`
- **Reviewer agent / model / effort:** Antigravity / Gemini 4 Neon (Medium) / default
- **Role / stage:** `reviewer` / `statement` (independent; authored nothing in package `special`)
- **Orca session:** `orca_session_id:0e087ece-426e-429f-9bb6-c5178fa4b024`
- **Terminal handle:** `structworker_8cf3632b-13c7-4b3b-8104-6bd81f42b52a`
- **Task / Dispatch:** `task_6f413bc8459a` / `ctx_9540dcaf6b52`
- **Review log identity:** `ctx_9540dcaf6b52`
- **Date:** `2026-12-14`
- **Reviewed candidate commit:** `3b3c3da2f2d15c7481cd40634910629db7990b8f` (main checkout HEAD at review time: `122bff112ec441c3b92b109d4a0795e4f420e962`; working tree blobs match candidate commit hashes byte-for-byte)

## Verified Candidate File Hashes

Computed via `campaign_ops.py receipt-hashes --commit 3b3c3da2f2d15c7481cd40634910629db7990b8f ...` and confirmed against working tree via `shasum -a 256`:

```text
commit 3b3c3da2f2d15c7481cd40634910629db7990b8f
sha256 448916ef906fadddc4c78e53e743b8ec2759ea3de7f849a44082548999c675df  blueprint/nodes/GE-S6-sphere.md
sha256 f78503abc7e04115dbdf8e1f5898fe013bfc7637a83c6b37488c7b4f4abd75f4  blueprint/nodes/GE-C6.1.md
sha256 ebc3047254e7ca8348bfefccea26486dafeaea80682bb5165285e855e2b72791  blueprint/nodes/GE-R6.2.md
sha256 b71871be198b453018dbaf4f562c527e19fc48c198efdd368ad7a1eda39748d7  blueprint/nodes/GE-S1-nonpositive.md
sha256 03d1c4bbdd34f391339905af5bde92942b6645ee217fdb678f2d53cdfdfa012e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SphereUniqueness.lean
sha256 03a3776ea9f5e251d1f988381b2d5d0d98baa5489721d9a69587db6f3d40101a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SphereImplication.lean
sha256 f1db0ccfe52f76970bc49bb08675ce9a51440544190e78df3971b5a6958d9c22  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TorusCounterexample.lean
sha256 ae4de95f197f14915b66a5624f02dfa8ca9c023a03a940f03dd8036d226f5883  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NonpositiveImplication.lean
```

## Summary of Verdicts

| Node | Declaration | `check_blueprint.py --review --no-build` | Verdict |
| --- | --- | --- | --- |
| `GE-S6-sphere` | `GrassmannianYangyang.sphereUniqueness` | exit 0, complete print (zero `⋯`) | **PASS** |
| `GE-C6.1` | `GrassmannianYangyang.sphereImplication` | exit 0, complete print (zero `⋯`) | **PASS** |
| `GE-R6.2` | `GrassmannianYangyang.torusCounterexample` | exit 0, complete print (zero `⋯`) | **PASS** |
| `GE-S1-nonpositive` | `GrassmannianYangyang.nonpositiveImplication` | exit 0, complete print (zero `⋯`) | **PASS** |

## Shared Convention Verification

- **Closed connected smooth surface**: All four statements use `{B : Type u_1}` with `[NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (Module.finrank ℝ B = 2)]` and `{M : Type u_2}` with `[TopologicalSpace M] [ChartedSpace B M] [IsManifold (modelWithCornersSelf ℝ B) ⊤ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]`. Using `modelWithCornersSelf ℝ B` enforces boundarylessness, and `[ConnectedSpace M]` implies nonemptiness. All statement inputs across the four nodes are `audited`.
- **Scalar curvature sign convention (`TauCeti`)**: Verified directly in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Scalar/Basic.lean` (lines 33–34, 214–222) and `Curvature/Ricci.lean` (lines 35–36, 52–55). `TauCeti` follows Lee (GTM 176, Ch. 7): `R(w,u)v = κ (⟨u,v⟩ w - ⟨w,v⟩ u)` gives `Ric = (dim - 1) κ g` and `scalarCurvature = n (n - 1) κ`. In dimension 2, `g.scalarCurvature x = 2 K(x)`, so `g.scalarCurvature x = 0` is equivalent to flatness ($K \equiv 0$) and `g.scalarCurvature x ≤ 0` is equivalent to nonpositive Gaussian curvature ($K \le 0$).

## Node-by-Node Review

### 1. `GE-S6-sphere` — `GrassmannianYangyang.sphereUniqueness` — **PASS**

- **Source:** `paper/sections/06-conclusion.tex:115-126`, `paper/sections/01-introduction.tex:97-100`.
- **Checker output:** `check_blueprint.py --root ../blueprint --review GE-S6-sphere --no-build` exited 0 with complete elaborated type and zero elisions. Statement inputs (`GE-D1-liouville`, `GE-D1-admissible`, `GE-D1-metric`, `GE-D1-sphere`, `GE-D4-chi`) are all `audited`.
- **Comparison with source & Conventions:**
  - Source states $\mathcal P_g = \{m_g\}$ for every smooth metric $g$ on $S^2$ or $\mathbb{RP}^2$.
  - For a closed connected smooth surface $M$, `0 < surfaceEuler B M` (with no `Orientable` restriction) holds if and only if $M$ is diffeomorphic to $S^2$ ($\chi = 2$) or $\mathbb{RP}^2$ ($\chi = 1$).
  - Conclusion `admissible g = {liouville g}` matches $\mathcal P_g = \{m_g\}$ as an exact singleton equality in `Set (ProbabilityMeasure (UnitSphere g))`.
  - Matches `variant: source`; no unlabelled adaptation.
- **Consumer interface:** Its sole consumer `GE-C6.1` (`sphereImplication`) has identical binders and hypothesis `0 < surfaceEuler B M`, and combines `sphereUniqueness g h` directly with `GE-S3-project` (`projectUnique`).

### 2. `GE-C6.1` — `GrassmannianYangyang.sphereImplication` — **PASS**

- **Source:** `overleaf/sections/06-conclusion.tex:9-13`, `paper/sections/06-conclusion.tex:108-128`.
- **Checker output:** `check_blueprint.py --root ../blueprint --review GE-C6.1 --no-build` exited 0 with complete elaborated type and zero elisions. All 11 statement inputs are `audited`.
- **Comparison with source & Conventions:**
  - Source Corollary 6.1: "For every smooth metric on $S^2$ or $\mathbb{RP}^2$, every base-equidistributed sequence of closed geodesics is Grassmannian-equidistributed."
  - Hypothesis `0 < surfaceEuler B M` covers both $S^2$ and $\mathbb{RP}^2$ without an orientability restriction.
  - Sequence quantification `∀ a : ℕ → MarkedOrbit g` and implication `ProjectedEquidistributed a (baseProjection g) (areaProbability g) → ProjectedEquidistributed a (lineProjection g) (lineProbability g)` match the audited cumulative equidistribution, normalized area, and Grassmannian line law definitions.
  - Matches `variant: source`; proof inputs `GE-S6-sphere` and `GE-S3-project` align cleanly with this signature.

### 3. `GE-R6.2` — `GrassmannianYangyang.torusCounterexample` — **PASS**

- **Source:** `overleaf/sections/06-conclusion.tex:16-19`, `paper/sections/06-conclusion.tex:130-140`.
- **Checker output:** `check_blueprint.py --root ../blueprint --review GE-R6.2 --no-build` exited 0 with complete elaborated type and zero elisions. All 5 statement inputs are `audited`.
- **Comparison with source & Conventions:**
  - Source Remark 6.2: "On a flat torus $(M,g)$, there exists $\mu\in\mathcal P_g$ with $\mu\ne \mathfrak{m}_{g}$."
  - Hypotheses `TauCeti.Orientable (modelWithCornersSelf ℝ B) M` and `surfaceEuler B M = (0 : ℤ)` select exactly the closed connected orientable surface of Euler characteristic $0$, i.e., the 2-torus (properly excluding the Klein bottle).
  - Hypothesis `∀ x : M, g.scalarCurvature x = (0 : ℝ)` expresses flatness ($K \equiv 0$) under `TauCeti`'s scalar curvature convention.
  - Conclusion `∃ μ : ProbabilityMeasure (UnitSphere g), μ ∈ admissible g ∧ μ ≠ liouville g` matches the source verbatim.
  - Matches `variant: source` and aligns with its proof input `GE-S6-parallel` (`parallelLaw`).

### 4. `GE-S1-nonpositive` — `GrassmannianYangyang.nonpositiveImplication` — **PASS**

- **Source:** `paper/sections/01-introduction.tex:102-113`.
- **Checker output:** `check_blueprint.py --root ../blueprint --review GE-S1-nonpositive --no-build` exited 0 with complete elaborated type and zero elisions. All 13 statement inputs are `audited`.
- **Comparison with source & Conventions:**
  - Source states that on closed surfaces of nonpositive curvature and negative Euler characteristic (passing to the orientation cover when necessary), Liouville measure is the unique admissible probability ($\mathcal P_g = \{m_g\}$) and every base-equidistributed sequence is Grassmannian-equidistributed.
  - Both orientation types are covered (no `Orientable` premise).
  - `surfaceEuler B M < (0 : ℤ)` encodes negative Euler characteristic.
  - `∀ x : M, g.scalarCurvature x ≤ (0 : ℝ)` encodes nonpositive Gaussian curvature $K \le 0$ (verified against `TauCeti` sign convention `scalarCurvature = 2 K`).
  - Conclusion is the conjunction of singleton uniqueness `admissible g = {liouville g}` and the cumulative implication `∀ a : ℕ → MarkedOrbit g, ProjectedEquidistributed a (baseProjection g) (areaProbability g) → ProjectedEquidistributed a (lineProjection g) (lineProbability g)` using the audited normalized area and line probabilities.
  - The added `GE-S2-liouville` proof edge is mathematically needed to supply $m_g \in \mathcal P_g$ for singleton equality `admissible g = {liouville g}` alongside `GE-L2.2` and `GE-S3-project`.
  - Matches `variant: source`; no external stubs are in scope of this review (the two external children proposed in `Open issues` remain to be specified/reviewed separately during expansion).

## What Was Not Checked

- Proofs (all four declarations are unfrozen `by sorry` statements; statement review only).
- Full project build, axiom closure (`--lean` / `--deep`), or external stub statements (`GE-X-RHW`, `GE-X-Han` are not yet created and no external nodes are in scope).
- The `GE-S1-nonpositive` proof expansion (requires separate expansion review since `difficulty: research`).
