# Conclusion package: independent statement review of eight v1 interfaces

- Reviewer identity: `ctx_602d5f6d18ac` (Dispatch). Agent claude, model claude-opus-5-5, effort medium, role reviewer, stage statement. Orca task `task_310ddf547e1e`, worker session `orca_session_id:6b57ba4c-16bb-4b4f-9775-f040afe28ddd`.
- Provenance: source lead Task `task_fe941e125b86`, Dispatch `ctx_58bf1285d338`, paper coordinator Run `run_cef001381d97`. Review Task settled in lead Run `run_e20c634ce13c`.
- Independence: I authored nothing in the conclusion package, and I made no proof contribution.
- Reviewed commit: `941c8aa8205106fe10d12cd4b5041862db6586e2` ("Prepare the conclusion package statement candidates"). It is contained in main HEAD `53d0936c8d2c`. None of the eight Lean files or eight node files changed between the candidate and HEAD, and none has uncommitted changes in the working tree (`git diff --stat 941c8aa82 HEAD` touches only `GE-S6-empty.md`).
- Date: 2026-12-13.

## Hashes (candidate blobs)

Computed by `campaign_ops.py receipt-hashes --commit 941c8aa8205106fe10d12cd4b5041862db6586e2 ...`:

```
sha256 cf11bd03694262b0eff45b25198ce79c2aecfe59efe6f68b5758e0584acef610  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/DenseLineLifts.lean
sha256 9bb30521f762ebcb9e6be117a9ea23216d167eae31670c556aae7f91b6a12222  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfCurvature.lean
sha256 b43b4dececf6b77a8386278ebdf23898da848188df97a86eb9c43d1ef6b4325b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MarkedPeriodSum.lean
sha256 7513c00bcb9f055aa0821c05f76d433f760f2e1948f97f4668e67c3e0081db50  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NonflatMetricInNeighborhood.lean
sha256 19781371eba4eb9b18b9ffd4349283c9d654a93348e62d7a190fc308cffcd1a5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnComplement.lean
sha256 ee8e405f7b8b09de5000a04442c447ef8cd6eab6e1a2726014b2d24b84fd200b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnInterior.lean
sha256 c78c8f063cfa0d5e2e6cfa62817f63a37f70a308d2262730960714e279fc27a4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualOfComplAndInterior.lean
sha256 57562e89f465a3785975eb55aefdb14ab8aae450334b83b2b1e70f96500eaea6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniformPeriodLowerBound.lean
sha256 1b8b93b14571936b37c3d60e3ed43c5040eb313baea8a847d0d7d315b82a120e  blueprint/nodes/GE-S6-C.md
sha256 0b83af831bfa5dfec719f89170f7fd52b40f6b8170e81615121965c24c8b1ddd  blueprint/nodes/GE-S6-O.md
sha256 8961205d602417c686ef1d969876fbf3241ed765d7e6d0176f9715d7942a86a8  blueprint/nodes/GE-S6-dense.md
sha256 5bcbc0d0a1a29ec03cbb464e689f3fe7a9e1f98b75f62175add44cb3706ae6ba  blueprint/nodes/GE-S6-glue.md
sha256 c13479e9750daaf5eea796d7203715b602f554f30110a064ce296fdea6895863  blueprint/nodes/GE-S6-lower.md
sha256 af2b234296e48df04e8809ba69312e63fc29edb765ca7dfe70a85d6f0bb6ab0f  blueprint/nodes/GE-S6-sum.md
sha256 1484c467c7ed09822c0bf77a9b50d3f12729341a290fb8ce16ef6a6404c31f13  blueprint/nodes/GE-S6-Hopf.md
sha256 6f326b91721b41b4159553c5acc25bee8df2c9468e080ca218d755308035a55a  blueprint/nodes/GE-S6-flat.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
```

The node hashes match the abbreviations in the brief.

## Commands and evidence

- `cd formalization_Yangyang && check_blueprint.py --root ../blueprint --no-build --review GE-S6-<n>` for each of C, O, dense, glue, lower, sum, Hopf and flat. Every run exited 0 and reported `[statement checked]`. Every print is complete: no `⋯`, and no printer failure or fallback marker. These runs used existing artifacts only. Each `.olean` is newer than its source file, and each source is byte-identical to the candidate blob. The only flag raised was divByZero (x / 0 = 0), for GE-S6-Hopf and GE-S6-flat (see below).
- The first attempt, run from the repository root without `--root ../blueprint`, failed with "module file(s) not found" for all eight nodes. That was a working-directory error, not a property of the candidates.
- I ran one targeted instance-record probe (`lake env lean` on a scratch file, no build; log at `formalization_Yangyang/.lake/logs/conclusion-review-insts.log`, exit 0). It lists the topology constants used in the statement types of GE-S6-C, GE-S6-O and GE-S6-flat. In all three the only topology on `SmoothMetric B M` is `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology`, the chart C^∞ topology Tau Ceti selects with `open scoped TauCeti.MetricCInfty`. No C² topology or other topology appears. The probe reads the declarations' statement types only, not proof terms.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/conclusion-eight-statements.md` returned: `OK check-names: 1 file(s), 27 distinct name(s), 27 found in sources, 0 by Lean probe, 0 unresolved` (log at `formalization_Yangyang/.lake/logs/conclusion-review-checknames.log`). This report cites no other report or packet.
- No full, parallel or dependency Lake build. No cache download. No proof experiment.

## Input definitions I relied on (read at source)

- `ProjectedEquidistributed γ q target` unfolds to `GrassmannianEquidistribution.ProjectedEquidistributed` (`formalization/.../Definitions/Measures/Projected.lean:23`). It says: for every `H : C(Z, ℝ)`, the ratio `(∑_{j∈range(n+1)} ∫_0^{T_j} H(q(φ_t z_j)) dt) / (∑_{j∈range(n+1)} T_j)` tends to `∫ H d target`. The quantifier `∀ H` sits inside the property, so one fixed sequence `γ` serves every test.
- `MarkedOrbit g` is `(geodesicFlow g).PeriodicTrajectory` (Tau Ceti `ClosedOrbit.lean:320`). Its fields are `point`, `period`, `period_pos : 0 < period`, `apply_period` and `exists_apply_ne` (the orbit is nonstationary). The period is any positive return time, so repeated traversals are counted.
- `lineProjection g = g.line : C(UnitSphere g, TangentLines g)` forgets orientation. `lineProbability g = g.grassmannianProbability` is the pushforward of Liouville probability (GE-D1-law, accepted).
- `g.scalarCurvature x` (Tau Ceti `Curvature/Scalar/Basic.lean:253`) is the scalar curvature of the Levi-Civita connection of `g`, defined as the metric trace of Ricci. The module docstring fixes the convention: `R(w,u)v = κ(⟨u,v⟩w − ⟨w,v⟩u)` gives scalar curvature `n(n−1)κ`, following Lee, GTM 176, Chapter 7. With `finrank ℝ B = 2` this gives Gaussian curvature `K = scal/2` with the correct sign (the round sphere is positive).
- `area g : FiniteMeasure M` is the Riemannian area (GE-D1-area, accepted). `NoConjugatePoints g` is the accepted GE-D1-region predicate.

## Findings, node by node

### GE-S6-C: `residualLineEquidistributedOnComplement` (PASS)

- Source: thm:main (overleaf/sections/01-introduction.tex:28, eq:grassmannian), restricted to 𝒞 as at paper 06-conclusion.tex:19–23. The source claims a residual set of metrics in 𝒞, each with a sequence of nonconstant closed geodesics satisfying eq:grassmannian.
- Lean: `∀ᶠ g in residual ↥{g | NoConjugatePoints g}ᶜ, ∃ γ : ℕ → MarkedOrbit g.val, ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)`. Here 𝒞 = Nᶜ carries the subtype topology of the chart C^∞ topology, and the residual is taken relative to 𝒞. This matches the node's Conventions.
- The ambient hypotheses are a model space with `finrank = 2`, a boundaryless smooth manifold (`modelWithCornersSelf`), and M compact, T2, second countable, Borel and connected. Orientability is not assumed, so the statement is faithful to "closed connected smooth surface, possibly nonorientable". `Nonempty M`, which `lineProbability` needs, follows from `ConnectedSpace`.
- Sums and tests: `range (n+1)` matches `∑_{j=1}^N`. The integrand `H(line(φ_t z_j))` over `[0, T_j]` is exactly `∫_0^{ℓ(γ_j)} H(γ_j(s), [γ̇_j(s)]) ds`, because the flow runs at unit speed and the line of the unit tangent is `[γ̇]`. "Nonconstant" is carried by `exists_apply_ne`, and periods count every traversal, as in the paper's convention at line 23.
- Symmetrized law (task check): the unsymmetrized line integral is what eq:grassmannian displays. It also represents the symmetrized probabilities η_γ of §6, because line projection is invariant under velocity reversal. The orbit integral of `H ∘ line` and that of `H ∘ line ∘ reverse` therefore coincide, so the symmetrized and unsymmetrized line averages agree. This is the content of `GrassmannianEquidistribution.projectedEquidistributed_iff` (same file, hypothesis `hq : ∀ y, q (R y) = q y`). The existential over `γ` comes before the quantifier over tests, so the same sequence serves every test, as the source requires.
- No issue.

### GE-S6-O: `residualLineEquidistributedOnInterior` (PASS)

- Source: thm:main on 𝒪 = int 𝒩 (06-conclusion.tex:25–34).
- Lean: the same conclusion as GE-S6-C, with the residual filter on the subtype `interior {g | NoConjugatePoints g}`, again in the chart C^∞ topology. The ambient hypotheses are the same as for GE-S6-C.
- Symmetrized law (task check): Theorem 1.4 gives η_{γ_j} ⇀ m_g for the symmetrized orbital probabilities. Composing a continuous `H` on G₁(M) with `line` gives a continuous test on the unit sphere. Its η_γ-integral equals the unsymmetrized time average, because `line ∘ reverse = line`. GE-S6-average then converts individual convergence into the cumulative period-weighted limit for that one sequence, simultaneously for every test. The Lean conclusion (one `γ`, then every `H` inside `ProjectedEquidistributed`) says exactly this. The paper's "Projection to G₁(M) gives eq:grassmannian" is faithfully represented.
- No issue.

### GE-S6-dense: `denseLineLifts` (PASS)

- Source: 06-conclusion.tex:42–45: "the tangent-line lifts are dense in G₁(M)".
- Lean: for any `g` and any `γ` with `ProjectedEquidistributed γ (lineProjection g) (lineProbability g)`, the set `⋃ j, lineProjection g '' (geodesicFlow g).orbit (γ j).point` is dense in `TangentLines g`. `Flow.orbit` is the orbit under all real times. For a periodic point it equals the image of `[0, T_j]`, so each term is exactly the tangent-line lift `{(γ_j(s), [γ̇_j(s)])}`.
- Strength: the statement holds for every smooth metric, not only residual ones, because the source's argument uses only full support of Λ_g, and that holds for every metric. This is not stronger than what the argument proves.
- Nit (prose only, not blocking): the first sentence of the node's Statement is garbled ("has dense union of its tangent-line images by a nonnegative continuous test in any nonempty open set and full support of the target"). Its second sentence states the claim correctly.

### GE-S6-glue: `residualOfComplAndInterior` (PASS)

- Source: 06-conclusion.tex:36–41.
- Lean: for any topological space `X`, any closed `s` and any `P`, if `P` holds on the residual filter of `↥sᶜ` and of `↥(interior s)`, then it holds on `residual X`.
- This is true without a Baire hypothesis. Both subspaces are open, and a nowhere dense subset of an open subspace is nowhere dense in X, so a relatively meagre set in either piece is meagre in X. The frontier `s \ interior s` of a closed set is closed with empty interior, hence nowhere dense. The exceptional set lies in the union of these three meagre sets. Either piece may be empty. The conclusion is the comeagre filter form, which is what "residual" means in thm:main. The dense G_δ refinement in the source's last sentence needs Baire, and the node correctly keeps it out of the interface.
- No issue.

### GE-S6-lower: `existsUniformPeriodLowerBound` (PASS)

- Source: 06-conclusion.tex:27–29: "a nonconstant closed geodesic of a fixed compact metric has a positive length lower bound".
- Lean: `∃ b > 0, ∀ γ : MarkedOrbit g, b ≤ γ.period`. The hypotheses are a finite-dimensional model, compact, T2, with no dimension restriction (variant `project`).
- This is true. Every positive return time of a nonstationary unit-speed periodic orbit is at least the minimal positive period. On a compact manifold that period is bounded below uniformly, for example by 2·inj(g) for a closed geodesic, or by the node's compactness argument. If M is empty the statement holds vacuously (take b = 1). The extra generality in dimension is correct and harmless.
- No issue.

### GE-S6-sum: `tendstoMarkedPeriodSum` (PASS)

- Source: 06-conclusion.tex:27–29: "The sum of the lengths tends to infinity".
- Lean: `Tendsto (fun n ↦ ∑ j ∈ range n, (γ j).period) atTop atTop`, for every sequence of marked orbits of a fixed compact metric. Using `range n` rather than `range (n+1)` changes nothing in the limit.
- True, and it follows from GE-S6-lower (`∑ ≥ n·b`). No issue.

### GE-S6-Hopf: `hopfCurvature` (PASS)

- Source: 06-conclusion.tex:3–7, citing Hopf p. 47: "a closed surface without conjugate points has nonpositive total curvature, with equality only if its Gaussian curvature vanishes identically". The nonorientable case follows on the orientation cover. The node gives a project proof (audit III.H).
- Lean: under the surface hypotheses (dimension 2, compact, T2, boundaryless, connected, orientability not assumed) and `NoConjugatePoints g`, the conclusion is `∫ x, scal_g(x)/2 ∂(area g) ≤ 0 ∧ (that integral = 0 → ∀ x, scal_g(x)/2 = 0)`.
- Curvature (task check): Gaussian curvature appears as `g.scalarCurvature x / 2`, with division by the real numeral 2. The divByZero flag is harmless here, because the divisor is the literal `(2 : ℝ) ≠ 0`. By the convention quoted above, scal = n(n−1)κ = 2K in dimension 2, so scal/2 is exactly K with the correct sign.
- Integrability: scal_g is a smooth, hence continuous, function on compact M, and `area g` is a finite Borel measure. The Bochner integral is therefore the genuine total curvature, not the junk value 0. So the equality clause cannot be satisfied vacuously, and the equality hypothesis is not trivially strong. The conclusion "K ≡ 0 everywhere" is Hopf's identically-vanishing statement.
- Connectedness is an extra hypothesis that the source does not need for this lemma. It is harmless here, and it matches the global surface convention.
- Note (not blocking): the Conventions section links GE-D2-cover, which is not among the statement inputs. That is a "See" reference only. The Lean statement uses no orientation cover.

### GE-S6-flat: `existsNonflatMetricInNeighborhood` (PASS)

- Source: 06-conclusion.tex:9–13: "Flat metrics have empty smooth interior".
- Lean: for `g` with `∀ x, scal_g(x)/2 = 0` (flat) and any `U ∈ 𝓝 g` in the chart C^∞ topology, there is some `h ∈ U` with `scal_h(x)/2 ≠ 0` for some `x`. This is exactly "the set of flat metrics has empty interior in the smooth topology".
- Curvature (task check): the same scal/2 convention as for GE-S6-Hopf, and the same harmless division by the nonzero numeral 2.
- Hypotheses suffice for the source argument. M is compact, connected (hence nonempty) and two-dimensional, so a smooth nonconstant `f` exists. On closed connected M, `Δ_g f ≢ 0` (a harmonic function is constant). The conformal ray `e^{2εf} g` tends to `g` in the chart C^∞ topology on compact M. The node's Lean correspondence cites `continuous_conformal_ray` for this.
- No issue.

## Summary verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| GE-S6-C | `GrassmannianYangyang.residualLineEquidistributedOnComplement` | PASS |
| GE-S6-O | `GrassmannianYangyang.residualLineEquidistributedOnInterior` | PASS |
| GE-S6-dense | `GrassmannianYangyang.denseLineLifts` | PASS |
| GE-S6-glue | `GrassmannianYangyang.residualOfComplAndInterior` | PASS |
| GE-S6-lower | `GrassmannianYangyang.existsUniformPeriodLowerBound` | PASS |
| GE-S6-sum | `GrassmannianYangyang.tendstoMarkedPeriodSum` | PASS |
| GE-S6-Hopf | `GrassmannianYangyang.hopfCurvature` | PASS |
| GE-S6-flat | `GrassmannianYangyang.existsNonflatMetricInNeighborhood` | PASS |

Non-blocking nits: the GE-S6-dense Statement prose is garbled in its first sentence, and the GE-S6-Hopf Conventions link GE-D2-cover without listing it as a statement input.

## What I did not check

- No proof verdict, and no check that the cited proof inputs (GE-T1.3, GE-T1.4, GE-S1-generic, GE-S2-closed, GE-S6-average, GE-D5-conformal, GE-S2-segment, GE-S2-liouville) suffice. I did not check their proofs.
- I did not re-review the accepted GE-D1 definitions. I relied on their accepted status and read their Lean bodies only far enough to interpret these statements.
- I did not open Hopf's original paper (p. 47). GE-S6-Hopf is not an external stub; it is a project proof, and I compared its statement with the citing paper's quotation of Hopf.
- No fingerprints exist yet: these targets are pre-freeze, and none is recorded.
- No `--lean` proof-status or axiom check.
