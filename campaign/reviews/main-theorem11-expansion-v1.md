# main-theorem11-expansion-v1: expansion review of GE-T1.1

## Identity and scope

- Reviewer: antigravity / Gemini 4 Neon (Medium) / default, role `reviewer`, stage `expansion` (fresh session; authored nothing in package `main`).
- Task / Dispatch: `task_b5ca5cd31490` / `ctx_efad070460ee` (Orca session `orca_session_id:1978faaa-7869-4655-9311-5bce6b9079ee`, terminal handle `structworker_4d6d31c2-35c8-42cd-b62b-64180f3310d6`). Verdict-line identity: `ctx_efad070460ee`.
- Source provenance: assigning lead `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`, intake `dispatch:ctx_6b3063b291d6`, paper coordinator Run `run:run_cef001381d97`.
- Scope: `expansion` for `GE-T1.1` (constitutional, frozen fingerprint `n1:000000003c2782d0`).
- Date: 2026-12-13.

## Reviewed bytes

Candidate commit `00ba50ae416a244321a5eb7eca9a2f5345db2d3a`. Hashes computed by:
`campaign_ops.py receipt-hashes --commit 00ba50ae416a244321a5eb7eca9a2f5345db2d3a blueprint/nodes/GE-T1.1.md formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem11.lean paper/sections/01-introduction.tex overleaf/sections/01-introduction.tex paper/sections/06-conclusion.tex`

- `sha256 8fcd276f9821f9729c7d58de46eb3414923a523305591e75b5760cbe504ad49a  blueprint/nodes/GE-T1.1.md`
- `sha256 e270b13f0a8e67d2a14fb35ad61f9a8947a5ac4e44c18bca84434f4263ada5cb  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem11.lean`
- `sha256 87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex`
- `sha256 f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40  overleaf/sections/01-introduction.tex`
- `sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex`

`blueprint/nodes/GE-T1.1.md` and `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Theorem11.lean` were unmodified in the working tree relative to `00ba50ae416a244321a5eb7eca9a2f5345db2d3a` (`git diff` empty) before appending my verdict line to `blueprint/nodes/GE-T1.1.md`.

## Mechanical checks

- From `formalization_Yangyang/`:
  `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --proof-layout GE-T1.1`
  Exit 0:
  ```
  ok GE-T1.1: Proof layout as the sketch gate requires
  ```
- Ran `check_blueprint.py --root ../blueprint --review` on `GE-T1.1`, all seven proof inputs (`GE-S6-C`, `GE-S6-O`, `GE-S6-glue`, `GE-S6-dense`, `GE-S1-curves`, `GE-S2-closed`, `GE-D1-region`), and all nine statement inputs (`GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-line`, `GE-D1-law`, `GE-D1-lines`, `GE-D1-liouville`, `GE-D1-sphere`), plus inspected the underlying audited Lean definitions (`ProjectedEquidistributed`, `UnitTangent.line`, `IsClosedGeodesic`).
- No cited report or packet filenames appear in the `## Proof` section of `GE-T1.1`, so no `--check-names` run on cited evidence was required.

## Verdict

| Node | Verdict |
| --- | --- |
| GE-T1.1 | PASS |

## GE-T1.1: step-by-step review

Frozen statement (`GrassmannianYangyang.theorem11`, from `--review GE-T1.1`): under `[Fact (Module.finrank ℝ B = 2)]`, `[IsManifold (modelWithCornersSelf ℝ B) ∞ M]`, `[CompactSpace M]`, `[T2Space M]`, `[SecondCountableTopology M]`, `[MeasurableSpace M]`, `[BorelSpace M]`, `[ConnectedSpace M]` (no orientability hypothesis),
```lean
∀ᶠ (g : SmoothMetric B M) in residual (SmoothMetric B M),
  ∃ (γ : ℕ → MarkedOrbit g),
    ProjectedEquidistributed γ (lineProjection g) (lineProbability g) ∧
    Dense (⋃ (j : ℕ), lineProjection g '' (geodesicFlow g).orbit (γ j).point)
```

- **Step 1 (The same property holds residually on both open regions).** PASS.
  - Defines $N = \{g : \mathrm{SmoothMetric}\;B\;M \mid \mathrm{NoConjugatePoints}\;g\}$ (`GE-D1-region`, audited).
  - Cites `GE-S2-closed` (`GrassmannianYangyang.closedNoConjugate`, `accepted`): exact same typeclass context as `GE-T1.1`, concludes `IsClosed (Set.ofPred fun g => NoConjugatePoints g)`.
  - Defines $P(g) :\equiv \exists \gamma : \mathbb{N} \to \mathrm{MarkedOrbit}\;g,\; \mathrm{ProjectedEquidistributed}\;\gamma\;(\mathrm{lineProjection}\;g)\;(\mathrm{lineProbability}\;g)$. Unfolding `ProjectedEquidistributed` (`formalization/.../Definitions/Measures/Projected.lean:23-27`) confirms this is exact convergence of the cumulative averages over `range (n + 1)` under `lineProjection g` to `lineProbability g` for every continuous real test $H \in C(\mathrm{TangentLines}\;g, \mathbb{R})$, with one sequence $\gamma$ independent of $H$.
  - Cites `GE-S6-C` (`residualLineEquidistributedOnComplement`, `sketched`) and `GE-S6-O` (`residualLineEquidistributedOnInterior`, `sketched`): from `--review`, both have the exact same typeclass context as `GE-T1.1` and state `∀ᶠ g : ↥(Nᶜ) in residual (↥(Nᶜ)), P g.val` and `∀ᶠ g : ↥(interior N) in residual (↥(interior N)), P g.val` respectively, matching Step 1's remark that the metric in $P$ is the underlying ambient metric `g.val`.

- **Step 2 (Residually many metrics have one sequence with both conclusions).** PASS.
  - Cites `GE-S6-glue` (`residualOfComplAndInterior`, `accepted`): polymorphic in `{X : Type*} [TopologicalSpace X] {s : Set X} {P : X → Prop}`, taking `IsClosed s`, `∀ᶠ x : ↥sᶜ in residual (↥sᶜ), P x.val`, and `∀ᶠ x : ↥(interior s) in residual (↥(interior s)), P x.val` to conclude `∀ᶠ x : X in residual X, P x`. Applied to `X = SmoothMetric B M`, `s = N`, and `P`, all three hypotheses are supplied verbatim by Step 1.
  - Uses filter monotonicity (`filter_upwards`): for each metric $g$ in the ambient residual event, unpacks the witness $\gamma$ and `hγ : ProjectedEquidistributed γ (lineProjection g) (lineProbability g)`.
  - Cites `GE-S6-dense` (`denseLineLifts`, `accepted`): exact same typeclass context plus `{g} {γ} (h : ProjectedEquidistributed γ (lineProjection g) (lineProbability g))`, concluding `Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point)`.
  - Pairing `hγ` with `denseLineLifts hγ` under the same existential witness $\gamma$ preserves the common sequence across all continuous tests and the density clause, matching the frozen conclusion of `GrassmannianYangyang.theorem11` verbatim.

- **Step 3 (The marked sequence gives the displayed arclength averages).** PASS.
  - Cites the forward direction of `GE-S1-curves` (`closedGeodesicOrbits`, `statement-frozen`) applied to each marked orbit $\gamma_j : \mathrm{MarkedOrbit}\;g$.
  - From `--review GE-S1-curves`, the forward direction provides for $c_j(t) := \mathrm{baseProjection}\;g\;(\mathrm{geodesicFlow}\;g\;t\;(\gamma_j).\mathrm{point})$:
    1. `IsClosedGeodesic g c_j (γ_j).period` (unit-speed closed geodesic of positive marked period $T_j = (\gamma_j).\mathrm{period}$, per `GE-D1-curve`),
    2. `∀ t : ℝ, (geodesicFlow g t (γ_j).point).val = TotalSpace.mk' B (c_j t) (curveVelocity IB c_j t)` (the flow trajectory is pointwise the velocity lift),
    3. `(∫ t in (0 : ℝ)..(γ_j).period, ‖curveVelocity IB c_j t‖) = (γ_j).period` (arclength equals the marked period $T_j$).
  - By `UnitTangent.line` (`formalization/.../UnitTangent/Lines.lean:36-39`), `lineProjection g u` maps `u.val = ⟨x, v⟩` to `(x, [v])`, so pointwise in $s \in \mathbb{R}$, `lineProjection g (geodesicFlow g s (γ_j).point)` equals `(c_j(s), [\dot c_j(s)])`.
  - Substituting pointwise into each summand `∫ s in (0 : ℝ)..T_j, H (lineProjection g (geodesicFlow g s (γ_j).point))` in `ProjectedEquidistributed` yields the numerator term $\int_0^{\ell_g(c_j)} H(c_j(s), [\dot c_j(s)])\,ds$, and summing $T_j = \ell_g(c_j)$ over `range (n + 1)` yields the denominator with full multiplicities.
  - The same pointwise identity over $s \in \mathbb{R}$ identifies `⋃ j, lineProjection g '' (geodesicFlow g).orbit (γ_j).point` with the union of the tangent-line lifts of the closed geodesics $c_j$.
  - `Lean correspondence` accurately states that the provider proves Steps 1–2 (the frozen trajectory statement) while Step 3 interprets that frozen statement in the paper's arclength-curve notation via `GE-S1-curves`.

- **Source correspondence (`paper/sections/01-introduction.tex:30-45`, `overleaf/sections/01-introduction.tex:28-43`, `paper/sections/06-conclusion.tex:18-46`).** PASS.
  - Matches `paper/sections/06-conclusion.tex:18-46` in structure: complement $\mathcal C$ (`GE-S6-C`), interior $\mathcal O$ (`GE-S6-O`), gluing across $\partial \mathcal N$ (`GE-S2-closed` + `GE-S6-glue`), and density from full support (`GE-S6-dense`, strengthened to the same witnessing sequence as noted in `Lean correspondence`).
  - No unrecorded source gap at the level of `GE-T1.1`: the analytic content is properly delegated to its frozen proof inputs, and the residual-set convention (comeagreness without requiring a separate dense-$G_\delta$ extraction) is already documented in `Conventions` and constitutionally frozen.
  - Standard met: every step names its exact frozen input, hypotheses, and output; a worker can formalize Steps 1–2 directly from the expanded proof without reading the paper.

## Findings

No blocking finding.

- **N1 (nit, `Open issues` note).** The existing `[note]` in `Open issues` ("The existing reduction still assumes individual convergence on O.") describes the historical `surface_main_reduction` in `formalization/`, whereas `GE-T1.1`'s expanded proof and provider consume the already-projected `GE-S6-O` directly. Non-blocking; no action required for the sketch gate.

## Not checked

- Expanded proofs or Lean implementations of the inputs (`GE-S6-C`, `GE-S6-O`, `GE-S6-glue`, `GE-S6-dense`, `GE-S1-curves`, `GE-S2-closed`) were not reviewed (out of scope; only their frozen statements and `GE-T1.1`'s use of them were checked).
- No Lean build or `lake` compilation of `Provider/Paper/Theorem11.lean` was run (expansion review scope; full builds avoided per task instructions).
- External stubs listed in `GE-T1.1`'s conditional closure were not audited.
