# lead1-interior-lines-acceptance-v1: acceptance review of GE-S6-O

- Reviewer: Dispatch `ctx_480f218956ec`, Task `task_f6be391d53fc`, Orca session `orca_session_id:3b27987c-8655-44d2-a60a-3d85ff6611ad`, terminal handle `structworker_1c12af11-18fa-47ce-969e-a152c3a1b58b`. Agent antigravity, model Gemini 4 Neon (Medium), effort default, role reviewer, stage acceptance. I authored nothing in package `conclusion`. I made no proof contribution, wrote no scratch and ran no compiler or Lake build.
- Assigning lead: Lead 1, through Task `task_f6be391d53fc`. Independent copy target: intake `dispatch:ctx_6b3063b291d6`, with fallback to paper coordinator Run `run:run_cef001381d97`.
- Date: 2026-12-14. Scope: acceptance. Non-constitutional source-facing step, interface version 1, ninth sole node in the acceptance chain ordered by `msg_61646581086b` (independent Antigravity review of Codex-only authorship per `msg_afaf9096cd37`).
- Candidate commit: `915994b93429b5982d78a7ab6442f6fadc986aad` ("Record scoped acceptance checks for GE-S6-O") on `formalize-thm11`. Before I appended the Review log line, `git status --short` confirmed that `blueprint/nodes/GE-S6-O.md`, both Lean files, `paper/sections/06-conclusion.tex` and `campaign/reviews/lead1-interior-lines-integration.json` were clean against HEAD.

## Candidate hashes

Pasted from `campaign_ops.py receipt-hashes --commit 915994b93429b5982d78a7ab6442f6fadc986aad ...`:

```
sha256 edd38a89d070d6b968e5a1ba14109b04d00386dccb9fa62dffa2a79c3023bad1  blueprint/nodes/GE-S6-O.md
sha256 bdeec82036f74213657b961a79d48974d391a6270e61f05f2b7a244ce86ab85d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnInterior.lean
sha256 67f8e4e45c5ab555f7eb1624e6c15f6c4f1550bfdaf65efb36a4c792882cb0fb  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ResidualLineEquidistributedOnInterior.lean
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 ff4ad3db1eb9e869d35cf9b7290ccee2a48b623e1229cca9758b2207c1d0235a  campaign/reviews/conclusion-eight-statements.md
sha256 0437900af4731de55e9ba941f2064a7abb74bc5b4af70b0f7423e98ceecda5a2  campaign/reviews/lead1-interior-lines-integration.json
sha256 88f5d4f9caa6341038230c6ee8f5a999ce9781bc21387e2adb71a6ca554b1f66  blueprint/nodes/GE-T1.4.md
sha256 72726d09bd823cf998786b9dac8d3473f737770de16b305e8fb34a281f82e287  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Theorem14.lean
```

The node hash matches the brief's `edd38a89d070d6b9…`. At the freeze commit `7e88a3086e1c8c8c76c2a1fd21364ae364cc87a1`, the frozen module blob hashes to `ee8e405f7b8b09de5000a04442c447ef8cd6eab6e1a2726014b2d24b84fd200b` (`git show 7e88a3086:… | shasum -a 256`), matching `campaign/reviews/conclusion-eight-statements.md` line 19.

## Mechanical evidence reused (not repeated)

- Scoped integration `campaign/reviews/lead1-interior-lines-integration.json` (schema `campaign-integration-manifest/v2`) was run at commit `6edb95be19ecee38324c4dcbf3b80b3f92f74cfb` with `verdict: PASS`, `failed: []`, `linters: true`, `build: false`, covering only `GE-S6-O` (the other 11 nodes of `conclusion` are listed as not covered). `git diff 6edb95be1 915994b93 --stat` touches only `campaign/checkpoints/lead-currents.md` and `campaign/reviews/lead1-interior-lines-integration.json`, so all hashes and checks apply directly to the candidate.
- Checks relied on: `status`, `node-gates`, `lean` (`GE-S6-O: proved`), `fingerprints` (recorded = live = `n1:00000000c803fc51`), `importers` (`GE-C1.2` and `GE-T1.1` keep their recorded fingerprints), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (0 failing files; 1 info note for 1 private declaration), `joint-import`, `holes` (`hits: []`), and `config-pins`.
- Saved log `formalization_Yangyang/.lake/logs/integration-conclusion/20261214T195533Z/blueprint.err` reads:
  `OK   GE-S6-O: proved, conditional on external stub(s) GE-S4-Bonahon, GE-X-liouville, GE-X-morseIndex, GE-X-morseTracking, GE-X-symplecticReturn (proved modulo cited results frozen as \`by sorry\`; not complete)`.
  (Two `WARN` lines in that log concern unrelated constitutional launches `ctx_84c95408af2d` and `ctx_f584031e5540`; `node-gates` passed.)
- I independently verified with `git diff 7e88a3086 915994b93 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ResidualLineEquidistributedOnInterior.lean` that the only change since the freeze is adding `import GrassmannianYangyang.Provider.Paper.ResidualLineEquidistributedOnInterior` and replacing `by sorry` with `Provider.residualLineEquidistributedOnInterior`. The frozen statement is byte-identical.
- I re-ran `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/conclusion-eight-statements.md` from the Lake directory: `OK check-names: 1 file(s), 27 distinct name(s), 27 found in sources, 0 by Lean probe, 0 unresolved`.

## Source correspondence (GE-S6-O): faithful

Source text: `paper/sections/06-conclusion.tex:25–34`, proving `thm:main` (`overleaf/sections/01-introduction.tex:28–43`, eq. `eq:grassmannian`) on $\mathcal O$:

> On $\mathcal O$, Theorem~\ref{thm:individual} gives a residual set of metrics with individual convergence \eqref{eq:individual}. Fix one of these metrics. The sum of the lengths tends to infinity since a nonconstant closed geodesic of a fixed compact metric has a positive length lower bound given by the injectivity radius. For each continuous test, split the average \eqref{eq:averages} into a fixed finite initial part and a tail on which the normalized orbit errors are uniformly small. The initial part has vanishing relative weight, so the averages converge to $m_g$. Projection to $G_1(M)$ gives \eqref{eq:grassmannian}.

Frozen declaration `GrassmannianYangyang.residualLineEquidistributedOnInterior` (`Frozen/Paper/ResidualLineEquidistributedOnInterior.lean:22–31`):

```lean
∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
  residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
  ∃ γ : ℕ → MarkedOrbit g.val,
    ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)
```

| Source element | Lean | Verdict |
| --- | --- | --- |
| Closed connected smooth surface, possibly nonorientable | `finrank ℝ B = 2`, smooth charted manifold (`IsManifold 𝓘(ℝ, B) ∞ M`), `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`, no orientability binder. Identical to accepted `GrassmannianYangyang.theorem14` | match |
| Residual subset of $\mathcal O = \operatorname{int} \mathcal N$ in $\operatorname{Met}^\infty(M)$ | `∀ᶠ g : interior {g : SmoothMetric B M \| NoConjugatePoints g} in residual (interior {g : SmoothMetric B M \| NoConjugatePoints g})` with `open scoped TauCeti.MetricCInfty GrassmannianEquidistribution.SmoothMetric` (chart $C^\infty$ topology) | match |
| Sequence of nonconstant closed $g$-geodesics (counting traversals) | `γ : ℕ → MarkedOrbit g.val`, i.e., `(geodesicFlow g.val).PeriodicTrajectory` (positive period, nonstationary, counting full marked period) | match |
| Cumulative Grassmannian equidistribution `eq:grassmannian` for every $H \in C(G_1(M))$ | `ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)` unfolds (`GrassmannianPorted/Paper/Definitions/Measures/Projected.lean:25–29`) to `∀ H : C(TangentLines g.val, ℝ)`, `(∑ j ∈ range (n + 1), ∫ t in (0 : ℝ)..(γ j).period, H (lineProjection g.val (geodesicFlow g.val t (γ j).point))) / (∑ j ∈ range (n + 1), (γ j).period) → ∫ z, H z ∂(lineProbability g.val : Measure _)` | match |

## Proof route (provider `GrassmannianYangyang.Provider.residualLineEquidistributedOnInterior`)

1. **One marked sequence selected per metric before any line test.** Lines 59–61 apply `filter_upwards [GrassmannianYangyang.theorem14 (B := B) (M := M)] with g h`, destructure `obtain ⟨γ, _, hγ⟩ := h`, and immediately supply `refine ⟨γ, fun H ↦ ?_⟩`. Thus a single sequence `γ : ℕ → MarkedOrbit g.val` is fixed for each metric `g` in the residual subset of $\mathcal O$ before quantifying over `H : C(TangentLines g.val, ℝ)`. The injectivity witness from `theorem14` is not required by `ProjectedEquidistributed` and is properly ignored.
2. **Equivalence of the two projected halves of the symmetrized-orbit law under reversal.**
   - Lines 67–69 prove `hline : ∀ z : UnitSphere g.val, lineProjection g.val (reversal g.val z) = lineProjection g.val z` via `(ProjectiveBundle.lineOf_eq_lineOf_iff _ _).mpr ⟨-1, neg_one_smul ℝ _⟩` (valid because `reversal` negates the unit tangent vector in the fiber and `lineProjection` projects to the unoriented real line).
   - In `private theorem period_mul_projected_test` (lines 25–38), `symmetrizedOrbit R γ` is definitionally `midpointProbability (orbitProbability γ) ((orbitProbability γ).map R)` (`GrassmannianPorted/Paper/Definitions/Measures/Orbital.lean:32–33`), whose underlying measure is `(2 : ℝ≥0∞)⁻¹ • (μ + μ.map R)` with `μ = Measure.map γ.circleMap AddCircle.haarAddCircle`. Pushing forward along continuous (hence measurable) `q` uses `Measure.map_smul`, `Measure.map_add`, `Measure.map_map`, `q ∘ R = q`, `← two_smul`, and `ENNReal.inv_mul_cancel` to establish `((symmetrizedOrbit R γ).map q : Measure Z) = μ.map q`. The two projected halves coincide identically.
3. **Cancellation of Haar probability normalization over the full marked period.** In `period_mul_projected_test` lines 39–45, `integral_map` rewrites `∫ z, H z ∂(μ.map q)` to `∫ y, (H ∘ q) y ∂(Measure.map γ.circleMap AddCircle.haarAddCircle)`, then `integral_map`, `AddCircle.integral_haarAddCircle`, `← AddCircle.integral_preimage γ.period 0`, `intervalIntegral.integral_of_le γ.period_pos.le`, and `Flow.PeriodicTrajectory.circleMap_coe` convert it to `γ.period⁻¹ * ∫ t in (0 : ℝ)..γ.period, H (q (φ t γ.point))`. Multiplying by `γ.period` cancels `γ.period⁻¹` via `mul_inv_cancel₀ γ.period_pos.ne'`, yielding the exact unnormalized arclength integral over the full marked period `[0, γ.period]`.
4. **Positivity and divergence of the matching prefix period sums.** Lines 73–74 invoke `GrassmannianYangyang.weightedLimit` (GE-S6-average, audited) with:
   - `hpos := fun j ↦ (γ j).period_pos` (`∀ j, 0 < (γ j).period`),
   - `hdiv := GrassmannianYangyang.tendstoMarkedPeriodSum γ` (GE-S6-sum, audited, for the exact same fixed metric `g.val` and sequence `γ`, giving `Tendsto (fun n ↦ ∑ j ∈ Finset.range n, (γ j).period) atTop atTop`),
   matching both hypotheses of `weightedLimit`, whose conclusion uses the nonempty prefix `Finset.range (n + 1)` in both numerator and denominator, matching `ProjectedEquidistributed`.
5. **Passage from individual convergence to the cumulative line law.**
   - `hmap` (lines 70–71) pushes `hγ : Tendsto (fun j ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop (𝓝 (liouville g.val))` forward along continuous `lineProjection g.val` via `ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`.
   - `htest` (line 72) evaluates against continuous `H` via `ProbabilityMeasure.continuous_integral_continuousMap H`, yielding convergence of `a j := ∫ z, H z ∂((symmetrizedOrbit (reversal g.val) (γ j)).map (lineProjection g.val) : Measure _)` to `∫ z, H z ∂(((liouville g.val).map (lineProjection g.val)) : Measure _)`.
   - `hweighted` (lines 73–74) applies `weightedLimit` to `a j` with weights `(γ j).period`.
   - `htarget` (line 75) identifies `(liouville g.val).map (lineProjection g.val) = lineProbability g.val` by `rfl` (confirmed from `GrassmannianPorted/Paper/Definitions/Measures/Liouville.lean:44` and `Frozen/Geometry/LineProbability.lean:27`).
   - Line 76 (`simpa only [Function.comp_apply, period_mul_projected_test _ _ _ hline H, htarget] using hweighted`) substitutes the projected summand identity into each term of `∑ j ∈ Finset.range (n + 1)` and closes `ProjectedEquidistributed γ (lineProjection g.val) (lineProbability g.val)`.

### Role of each proof input

| Input | Role in Lean | Status/remark |
| --- | --- | --- |
| `GE-T1.4` | Supplies the residual subset of $\mathcal O$ and per-metric sequence `γ` with `symmetrizedOrbit (reversal g.val) (γ j) → liouville g.val` | accepted at `8bb7b30dd`, conditional on the same five external stubs; exact ambient hypotheses |
| `GE-S6-sum` | `tendstoMarkedPeriodSum γ` gives divergence of `∑ j ∈ range n, (γ j).period` for the fixed metric `g.val` | audited; exact case |
| `GE-S6-average` | `weightedLimit` converts individual test convergence to `range (n + 1)` period-weighted convergence | audited; exact case |
| `GE-D1-sym`, `GE-D1-liouville`, `GE-D1-reverse` | Used directly in `period_mul_projected_test`, `hline`, `hmap`, `htarget` | accepted |
| `GE-D1-base` | Appears in the type of `theorem14` (its unused distinctness conjunct); not invoked directly in the provider body | accepted (minor metadata note, see F-2) |

## Chronology

- Statement candidate created at `941c8aa82` (`2026-12-13`).
- Independent statement review `ctx_602d5f6d18ac` (`campaign/reviews/conclusion-eight-statements.md`) launched `2026-12-13T22:15:01+00:00` and recorded at `307aca5e5` (`2026-12-13 17:35:42 -0500`), verdict PASS.
- Frozen at `7e88a3086e1c8c8c76c2a1fd21364ae364cc87a1` (`2026-12-13 17:39:06 -0500`), strictly after the statement review.
- Proof edges registered at `7d7c7f8c7` (`2026-12-13 17:53:13 -0500`).
- Initial provider added at `4a304613afa0253225aae4a1038417b278f0f06b` (`2026-12-13 18:01:26 -0500`), strictly after the freeze (expansion review was not required: difficulty `standard`, threshold `hard`).
- Promoted to `sketched` at `6afe74480` (`2026-12-13 18:07:57 -0500`).
- Direct adaptation commit `a918f091e3ffbba506186cfa5ff80c354002e00f` (`2026-12-13 21:42:45 -0500`) replaced the strict-library import of `Projected` with the self-contained `private theorem period_mul_projected_test` in the provider.
- Frozen module linked to provider at `c54de12572d89bba394f24f754f55fdda1b17337` (`2026-12-14 07:30:59 -0500`).
- Status promoted to `formalized` at `f91ac688204423233bd3ccd365ffaa1280cde8e6` (`2026-12-14 07:46:43 -0500`).
- `GE-T1.4` accepted at `8bb7b30dd18c33722c60ae5b73923778821ee9a6` (`2026-12-14 14:54:56 -0500`).
- Scoped integration run at `6edb95be1` and committed at candidate `915994b93429b5982d78a7ab6442f6fadc986aad` (`2026-12-14 14:58:24 -0500`).

No provider or helper Lean predates the freeze. Chronology is clean.

## Conditional external stubs

`GE-S6-O` is accepted as **conditional on exactly `GE-S4-Bonahon`, `GE-X-liouville`, `GE-X-morseIndex`, `GE-X-morseTracking`, and `GE-X-symplecticReturn`** (proved modulo cited results frozen as `by sorry`; not complete, never audited while any stub remains).

- Each of the five nodes carries `external: true` in its frontmatter (`blueprint/nodes/GE-S4-Bonahon.md`, `GE-X-liouville.md`, `GE-X-morseIndex.md`, `GE-X-morseTracking.md`, `GE-X-symplecticReturn.md`) and has a recorded PASS statement review.
- The saved checker log `formalization_Yangyang/.lake/logs/integration-conclusion/20261214T195533Z/blueprint.err` reports this exact list and no other `sorry`.
- `GE-S6-O`'s own frozen and provider modules contain no `sorry`, `admit`, or `axiom` (`holes: PASS`, `hits: []`).
- All five stubs enter transitively solely through accepted `GE-T1.4` (accepted at `8bb7b30dd` with the identical five-stub closure); `GE-S6-sum` and `GE-S6-average` are `audited` (unconditional).

## Findings

- **F-1 (non-blocking, stale status wording in Lean correspondence).** `blueprint/nodes/GE-S6-O.md` line 52 still reads: *"The deduction awaits the proof of Theorem 1.4."* This wording is stale now that `GE-T1.4` is accepted (`8bb7b30dd`, conditional on the five external stubs) and `GE-S6-O` is linked (`c54de1257`) and `formalized` (`f91ac6882`). It should be updated (at coordinator cleanup) to reflect that `GE-S6-O` is proved modulo `GE-T1.4`'s five external stubs.
- **F-2 (non-blocking, minor correspondence/metadata note).** `blueprint/nodes/GE-S6-O.md` line 56 references `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:73` for `period_mul_integral_projection` (which lies at line 88 in the ported file and is adapted directly as `private theorem period_mul_projected_test` in the provider). Also `GE-D1-base` in `proof_inputs` enters only via the unused distinctness conjunct of `theorem14`'s type, not via a direct call in the provider. Neither affects mathematical or Lean soundness.

No blocking finding.

## Verdict

- **GE-S6-O: PASS**, conditional on external stubs `GE-S4-Bonahon`, `GE-X-liouville`, `GE-X-morseIndex`, `GE-X-morseTracking`, and `GE-X-symplecticReturn`. Not complete.

## What I did not check

- No Lean compilation, Lake build, or global axiom audit (reused scoped integration `campaign/reviews/lead1-interior-lines-integration.json` with `build: false`; full build and axiom check remain with `remote_verify.py`).
- Did not re-audit the internal proofs of `GE-T1.4` (accepted), `GE-S6-sum` (audited), `GE-S6-average` (audited), or the source fidelity of the five external stubs' frozen Lean bodies (covered by their statement reviews and prior acceptances in this chain).
- Did not visually inspect `paper/main.pdf`; compared against `paper/sections/06-conclusion.tex` and `overleaf/sections/01-introduction.tex` (with `source-provenance` confirming `paper/main.pdf` matches `blueprint/inventory.json`).
- Did not review the other 11 nodes of `conclusion`, which are outside this scoped assignment.
