# Statement review: jacobi index children (GE-S2-segment, GE-S2-persist, GE-S2-square)

## Provenance

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. Terminal handle `structworker_fca20e12-f800-49e1-9845-ea07c2d72a84`, Orca session `62cf672f-558a-44c8-b5be-bfd301ac9989`, Task `task_5b83c06f1af1`, Dispatch `ctx_757a333626db`. The verdict lines use the Dispatch id.
- I authored nothing in the jacobi package and made no proof contribution.
- Lead: Run `run:run_ddd112c20fc9`, provenance Task `task_4932eea95e05` and Dispatch `ctx_ecf3b2e00f26`. Copy goes to paper coordinator Run `run:run_cef001381d97`.
- Date: 2026-12-13.

## Reviewed candidate

Commit `3bd9fc9d473720677d7691833d8b9774c228a437`. `git diff --stat` of the three node files and `Frozen/Paper/` against it is empty in the working tree.

Hashes from `campaign_ops.py receipt-hashes --commit 3bd9fc9d473720677d7691833d8b9774c228a437 ...`:

```
sha256 09d5f34cd9319f3af745f3e5c7436318d92a5a256778821152428f057acbbee1  blueprint/nodes/GE-S2-segment.md
sha256 f670a6b6e0637db9a8ce589c1f3a489eb5e7a16d1e6c3786cb725f8312e125f1  blueprint/nodes/GE-S2-persist.md
sha256 005ee8db434ba9165fbc9e0216133ce806cc40a54b5e38d98c1609832f2a1f1e  blueprint/nodes/GE-S2-square.md
sha256 c9984d58fce1ee1058076a9a0fa1a0c0c0e2196f1e1f5b83351cb9595f10f18c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean
sha256 19cb27dca1a8ec9c6f43d1ee841035e2e5daa1b4f1ec947e17e588146fa5fbb4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndexPersistence.lean
sha256 ebeb99a0560007298d7f9b5735ec52634d8830c3cb6a56a86a7a8d0bf39a15a1  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PositiveJacobiIndex.lean
sha256 e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
```

These are untracked logs under formalization_Yangyang/, hashed with `shasum -a 256`:

```
d09be3169607690ee80a3650b728b55faabefed0d0d7ef3361c32c9fd7469cf5  .lake/logs/jacobi/segment-review-candidate.log
e2d05102a6dae43950580a2147a23490e3760ccd6986cbc2ea739260d6a1b20c  .lake/logs/jacobi/persistence-review-candidate.log
7bc7ecf9fa713982c8445a6f876145a408269a796fab2a350ae629c35af6996a  .lake/logs/jacobi/square-review-candidate.log
c0b547083c710cd82cbe4bbd6824a4bf61bd9b0bac0a8e8764d0f4606ab37eea  .lake/logs/jacobi/persist-instance-review-ctx_757a333626db.log
```

## Commands executed

- From the formalization_Yangyang directory, for each node: `python3 .../check_blueprint.py --root ../blueprint --no-build --review <ID>`. All three printed `[statement checked]`, exited 0 and printed no `⋯` in the statement. GE-S2-square also listed "divByZero: x / 0 = 0" as an operation to confirm.
- I made one targeted statement-only record of GE-S2-persist, a `#check @normalIndexPersistence` with `pp.explicit`, `pp.deepTerms`, `pp.maxSteps 1e8` and `pp.proofs false`, run with `lake env lean` on a scratch file in `$TMPDIR`. It exited 0 and its log is `.lake/logs/jacobi/persist-instance-review-ctx_757a333626db.log`. It contains no proof terms; its only `⋯` marks are elided proof arguments, because `pp.proofs` was false. I used it only to identify the topology instance on the `nhds` filter. The verdict rests on the complete `--review` print.
- I did not rerun the compile, quality and import-consumer checks, or `--check-print` on the lead's logs. The Task reports that they pass.

## Source

overleaf `lem:index-criterion` (02-preliminaries.tex:90-97): "The geodesic $\gamma$ has conjugate points if and only if it admits a negative compactly supported index variation. If $I_{\gamma_{x,v}}(b,b)<0$, the inequality persists for the same $b$ under small changes of $(x,v)$ and small $C^2$ changes of $g$, using radial identification. The directions with conjugate points form an open invariant set, and $\mathcal C$ is open."

overleaf `lem:positive-jacobi` (100-107): "If $j$ is a positive solution of the normal Jacobi equation along $\gamma$ on all of $\mathbb R$, then $I_\gamma(b,b)=\int_{\mathbb R}j^2(\frac{d}{dt}\frac{b}{j})^2dt$ $(b\in C_c^\infty(\mathbb R))$." paper/…:62-69 writes the equation as $j''+Kj=0$ with $K=K_g\circ\gamma$.

The index form (eq:index) is $\int_{\mathbb R}((b')^2-K_g(\gamma(t))b^2)\,dt$ for $b\in C_c^\infty(\mathbb R)$.

## Shared definitions checked

- `normalIndex g z b = ∫ t, (deriv b t)^2 - g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * b t ^ 2`. This matches eq:index along $\gamma_z$, with $K_g=\mathrm{scal}/2$ when the dimension is 2. For smooth compactly supported $b$ the integrand is continuous with compact support, so the Bochner integral is not the junk value 0.
- `HasConjugatePoints g γ`: a Jacobi field of the Levi-Civita connection of `g` on all of ℝ that vanishes at two distinct times and is nonzero somewhere. It is applied to `fun t ↦ baseProjection g (geodesicFlow g t z)`, which is $\gamma_z$.
- `radial g h : UnitSphere g ≃ₜ UnitSphere h` is `g.radial h`. It is built from `radialMap`, which sends z to `h.normalizeVector z.val` $=z/|z|_h$ at the same footpoint, so it runs from g to h.
- `chartC2Topology` is TauCeti's `chartCkTopology 2`: uniform convergence on compact chart sets of chart derivatives of order at most 2.
- `reversal g` negates the vector in the tangent fibre (`g.reverse`).

## GE-S2-segment: PASS

The elaborated statement is: for B with finrank 2, M compact, T2, second countable and connected, a smooth metric g and z ∈ UnitSphere g,
`HasConjugatePoints g (t ↦ π(φ^g_t z)) ↔ ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0`.

1. Both directions are present, matching "if and only if" in the source and in the node.
2. Conjugate times are not restricted: the Jacobi field lives on the whole line and its two distinct zeros can be anywhere in ℝ. This matches "complete unit geodesic … two distinct conjugate times". The field is required to be nonzero somewhere. A tangential Jacobi field $(a+bt)\gamma'$ with two zeros is zero, so this definition is equivalent to having a nontrivial normal Jacobi field vanishing twice, which is the source's meaning.
3. The witness is a real function ℝ → ℝ, C^∞ (`⊤ = ∞`, not `ω`), with compact support. The inequality is strict. This is $C_c^\infty(\mathbb R)$ as in the source.
4. The surface hypotheses are present: finrank 2, and compact plus T2 plus connected is "closed, connected". Curvature is scal/2. The flow is the unit-speed flow on the unit sphere bundle.
5. The source lemma does not bound the segment, so the statement neither strengthens nor weakens it. Both directions are true, by the standard argument in the outline.
6. GE-X-morseIndex is only a proof input: the frozen module imports only `HasConjugatePoints` and `NormalIndex`, and the statement does not mention `morseIndex`.

## GE-S2-persist: PASS (variant generalized)

The statement is a conjunction of three parts.

(a) For every z, and every smooth compactly supported b with `normalIndex g z b < 0`, the following holds `∀ᶠ p in 𝓝 (g, z)` on `SmoothMetric B M × UnitSphere g`: `normalIndex p.1 (radial g p.1 p.2) b < 0`.
- The test is the same b throughout: it is quantified before the eventually-filter and does not depend on p.
- The topology is the product of chart C² and the sphere subspace topology. The explicit record shows `@nhds (Prod …) (@instTopologicalSpaceProd … (@Bundle.ContMDiffRiemannianMetric.chartC2Topology …) (@instTopologicalSpaceSubtype (TangentBundle …) …))`. The C² instance comes from the `letI` and is the only metric topology in scope, since the file does not open the MetricCInfty scope.
- A product neighbourhood filter is equivalent to "∃ U ∋ z, W ∋ g (C²)" with the conclusion holding on U × W, which is the node's wording.
- The radial direction is correct: w ∈ UnitSphere g goes to w/|w|_h ∈ UnitSphere h, and the index is taken along the h-geodesic from that point. This is the source's "using radial identification".

(b) For all z and all real t, `negative (φ^g_t z) ↔ negative z`. Every real time shift is covered, in both directions.

(c) For all z, `negative (reversal g z) ↔ negative z`.

Truth. (b) and (c) follow by the substitutions $b(\cdot-t)$ and $b(-\cdot)$. These keep the class $C_c^\infty$ and the value $\int (b')^2$. The geodesic from $-z$ is $\gamma_z(-t)$.

For (a), C² closeness gives $C^1$ closeness of the spray and uniform closeness of curvature. On the compact support of b the geodesics are then uniformly close, and only the $\int K b^2$ term changes.

Generalization. There is no `finrank = 2`, connectedness or second-countability hypothesis. The claim is still true for the quantity actually defined in any dimension, because scal/2 depends continuously on the metric in C² and the same argument applies. Reversal invariance goes beyond the source's "invariant set", and the node's Conventions disclose it. Both choices are sound for a `generalized` variant, and the consumers only instantiate it on surfaces.

## GE-S2-square: PASS

Hypotheses:
- `j : ℝ → ℝ` with `ContDiff ℝ 2 j`: C² regularity.
- `∀ t, 0 < j t`: positivity on the full line.
- `∀ t, deriv (deriv j) t = -(scal(γ_z t)/2) * j t`, which is $j''=-Kj$, that is $j''+Kj=0$. The sign is correct, and the equation is required at every real time.
- `b` with `ContDiff ℝ ∞ b` and `HasCompactSupport b`: a smooth, compactly supported real function.

Conclusion: `normalIndex g z b = ∫ t, j t ^ 2 * (deriv (fun s ↦ b s / j s) t) ^ 2`. This is eq:positive-jacobi.

1. The flagged divByZero operation is harmless: `j s > 0` for every real s, so the denominator is never 0. `b/j` is genuinely C² and has compact support.
2. With j only C², the derivatives `deriv (deriv j)` and `deriv (b/j)` are the classical ones, so no junk value enters.
3. The identity is true. With $u=b/j$, the integrand $(b')^2-Kb^2-j^2(u')^2$ equals $(jj'u^2)'$ by the ODE. The function $jj'u^2$ is C¹ with compact support, so its integral is 0, and both sides are integrable.
4. The node asks only for C², where the source has an unspecified "solution", so this is no stronger than the source. The finrank-2 hypothesis is present, so scal/2 is K.
5. The source's "In particular … admits no such solution" is not part of this node. That belongs to the decomposition (the consumer is GE-L2.4) and is not a defect of this statement.

## Findings

No defects in any of the three statements. Two remarks need no change:
- GE-S2-persist drops the surface hypotheses. This is a disclosed and true generalization.
- `GE-D1-jacobi` is shown as `statement-frozen` in the brief's input table but as `accepted` in the checker's recorded status. This is a bookkeeping difference for the coordinator, not a statement issue.

## Not checked

- No proof verdict.
- I did not check the bodies of the upstream frozen definitions beyond those quoted above: `geodesicFlow`, `UnitSphere`, `scalarCurvature` and the Jacobi-field predicate in `GrassmannianEquidistribution`. These are accepted or frozen inputs.
- I did not rerun the compile, quality, import-consumer or `--check-print` checks on the lead's logs.
- The Lean-correspondence imports from `formalization/` at `836d63c` were not reviewed.
- Canonical freezes and fingerprints are left to the paper coordinator.

## Verdicts

- GE-S2-segment: PASS
- GE-S2-persist: PASS
- GE-S2-square: PASS
