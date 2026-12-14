# Acceptance review: GE-S5-periodicJacobi (lead2-periodic-jacobi-acceptance-v1)

## Identity and provenance

- Reviewer: Dispatch `ctx_08e628b3f11a`, Task `task_8c203b1c603e`, Orca session `1913936f-a84d-48e7-8a9d-0513d7aac81b`; agent claude / model claude-opus-5-5 / effort medium; role reviewer, stage acceptance.
- Independence: I authored nothing in the geodesics package, made no proof contribution and ran no compiler experiments.
- Date: 2026-12-14.

## Verdict

**GE-S5-periodicJacobi: PASS, conditional on external stub GE-X-symplecticReturn only** (proved modulo that cited result, frozen as `by sorry`; not complete, not auditable while the stub remains).

## Reviewed commit and file hashes

Candidate commit `36984ebdfa644cf4826de19c1cda601703499923`. Hashes below were pasted from `campaign_ops.py receipt-hashes --commit 36984ebdfa644cf4826de19c1cda601703499923 ...`:

| sha256 | path |
| --- | --- |
| 73e6bfdef4f0944883ffa0f11178410f480a6c1cbe154d3c323fb93590211f77 | campaign/reviews/lead2-periodic-jacobi-integration-v1.json |
| 1015563e1d331925fd2fd9ccae5c0619b398956fdae915b172d1dd8f1ce34383 | blueprint/nodes/GE-S5-periodicJacobi.md |
| 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052 | blueprint/nodes/GE-X-symplecticReturn.md |
| 83daee506c1d7d409362f8aacdcc933faeb90b02c45ddd3b51b63a8df125004f | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PeriodicJacobi.lean |
| 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5 | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean |
| 072c32cb49ace50e36bcf1d69fa19b21e4a3f757c0f3085deff64f9efa228cc7 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicJacobi.lean |
| 238f279dc9f0ff38f4a24f05e01ed74e38aa03aa445c39c0bcf600a019461976 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/PeriodicJacobi/NormalSliceFixed.lean |
| e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123 | paper/sections/05-selection.tex |

The manifest records commit `5d6b132c7`. `git diff --stat 5d6b132c7 36984ebdf` shows only the manifest file added. `git diff --stat 36984ebdf b2042c616` is empty for the node, the frozen modules, the stub and both provider modules. `git status` shows no working-tree changes to them. So the reviewed bytes are those the manifest checked.

## Mechanical receipts (rerun, not repeated beyond this)

- `check_blueprint.py --root ../blueprint --lean GE-S5-periodicJacobi` (run from `formalization_Yangyang/`): `OK   GE-S5-periodicJacobi: proved, conditional on external stub(s) GE-X-symplecticReturn (proved modulo cited results frozen as `by sorry`; not complete)`, with `WARN ... reviewer confirms intended Lean meaning of divByZero`.
- `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-periodicJacobi.md`: `OK check-names: 1 file(s), 8 distinct name(s), 8 found in sources, 0 by Lean probe, 0 unresolved`.
- Integration manifest: verdict PASS with `failed: []`. Every check row is PASS or SKIP, and SKIP is used only for baseline, consumer-uses and importers, each with its stated reason. Rows include holes, provider-chronology, freeze-to-current, review-chronology and config-pins PASS. `conditional_on` = `{GE-S5-periodicJacobi: [GE-X-symplecticReturn]}`.

## Findings

### 1. Source fidelity: no issue

Source: paper/sections/05-selection.tex:78–85, the nondegeneracy argument. "If some iterate were degenerate, it would carry a nonzero periodic normal Jacobi field J. Indeed the normal initial data of such fields are the fixed vectors of the linearized return … The boundary terms cancel also on a one-sided geodesic, where the scalar coefficient in a parallel normal frame and its derivative are both antiperiodic."

The frozen `GrassmannianYangyang.periodicJacobi` matches this:
- Hypothesis: `g.HasMultiplier γ.point γ.period 1`, i.e. a fixed vector of the linearized return at the full marked hit. There is no minimal-period hypothesis, which suits "every iterate".
- Conclusion: there are σ ∈ {−1, 1}, a C∞ parallel unit normal `N` with `ht ▸ N (t+T) = σ • N t`, and a C∞ scalar `y` with `(y 0, deriv y 0) ≠ (0,0)`. Both `y` and `deriv y` are σ-twisted periodic, and `y'' + (scalarCurvature (c t) / 2) y = 0`. σ = −1 is exactly the paper's "antiperiodic on a one-sided geodesic" case, so the statement is the `generalized` variant the node declares.
- The Lean statement matches the node's Statement and Conventions clause by clause: smooth total-space lift, DₜN = 0, ⟨N,c′⟩ = 0, ⟨N,N⟩ = 1, transport along `c(t+T) = c(t)` via `▸`, and K = scalarCurvature/2.
- divByZero warning: the only division is `g.scalarCurvature (c t) / 2` by the literal 2, so the `x / 0 = 0` convention never applies. I confirm the intended meaning.
- The statement review `ctx_f5ace7c946d1` preceded the freeze (`c8f90fe00` 02:42:57, freeze `13e6972d5` 02:44:08). I agree with it.

### 2. External stub closure: GE-X-symplecticReturn only, no issue

- The node's `proof_inputs` is `[GE-X-symplecticReturn]`, and that node has `external: true` and status statement-frozen. Its frozen statement passed statement review v3 (`ctx_3541524a39d7`) after two failed versions, and it states the Contreras §2 pp. 766–767 construction. It gives a transverse slice σ on ker λ_θ = θ⊥ ⊕ θ⊥ with horizontal/covariant-vertical derivative normalization at 0, a local return map P with inverse Q and differentiable hitting time δ, δ(0) = a, and σ(P u) = φ_{δ u}(σ u). It also gives symplectic preservation of D₀P and the normal Jacobi identity D₀P(J(0), DₜJ(0)) = (J(a), DₜJ(a)).
- The provider uses exactly these fields. `exists_fixed_normal_data` destructures `externalSymplecticReturn B M g γ` and uses U, σ, smoothness, the horizontal and vertical derivative identities, P(0) = 0, differentiability of P, δ(0) = a, differentiability of δ, the hitting identity and the Jacobi identity. The symplectic field and Q are discarded (`_`). That is acceptable: the fixed vector comes from HasMultiplier, not from the determinant.
- The checker reports `proved, conditional on ... GE-X-symplecticReturn`, and the manifest `holes` row is PASS. There is no other `sorry`, `admit` or axiom in the package modules.

### 3. Proof-route fidelity: no issue (one documented, equivalent reordering)

- **Step 1** (NormalSliceFixed.lean):
  - `exists_surface_flowBox` builds a smooth regular flow box `e₀` through the orientation double cover.
  - `psi_fderiv_injective` shows that the slice projection ψ = e₀.project ∘ σ has injective derivative at 0. A kernel vector u gives c0·θ = u.1 ⊥ θ, so c0 = 0 and u.1 = 0. The vertical part then vanishes by the covariant-derivative normalization. This is the node's claim that "the horizontal and covariant velocity derivatives identify the two normal lines, complementary to the flow direction".
  - A dimension count (θ⊥ has dimension 1) makes this derivative bijective.
  - `poincare_local_conjugacy` proves ψ ∘ P =ᶠ e₀.poincare T ∘ ψ from the flow law and the box's `time` field. This is "the supplied germ equals its marked return by uniqueness in the box".
  - `g.hasMultiplier_iff` (chart independence of HasMultiplier over regular boxes) and `Planar.multiplier_ofReal` turn the complex multiplier 1 into a real eigenvector of D(e₀.poincare T). That vector is pulled back to a nonzero w₀ with D₀P w₀ = w₀, and the stub's Jacobi identity then gives w₀ = wₐ.
  - This follows Step 1 of the node, including "either the real or imaginary part gives a nonzero real fixed vector", which is handled by `multiplier_ofReal`.
- **Step 2** (PeriodicJacobi.lean):
  - `parallel_normal_with_holonomy` takes N as the second vector of a parallel orthonormal frame from `parallel_tangent_frame`. It is unit and normal along the whole line.
  - Here the Lean route differs slightly from the node. The node solves the scalar ODE first and sets J = yN. The Lean instead solves the vector Jacobi equation with initial data w₀ (`IsGeodesicCurveOn.exists_isJacobiFieldOn`), defines y = ⟨J, N⟩, and derives J = yN, DₜJ = y′N and y″ + (scal/2)y = 0. The last uses `curvatureTensor_eq_scalarCurvature_div_two_smul`, the surface curvature identity the node cites.
  - C∞ regularity of y comes from bootstrapping the ODE (`smooth_of_second_deriv_eq_neg_mul`).
  - The two routes are mathematically equivalent by ODE uniqueness, and the node's own Lean correspondence paragraph describes the Lean route accurately. Not a finding.
- **Step 3**:
  - σ := ⟨N(T) transported, N(0)⟩. Orthonormality in dimension 2 gives transported N(T) = σN(0), and σ² = 1.
  - Parallel uniqueness (`eq_of_alongCurve_eq_zero_of_mdifferentiableAt`) applied to the shifted N and to σN gives the holonomy relation for every t.
  - The return identity w₀ = wₐ, plus Jacobi uniqueness under the shift t ↦ t+T (`jacobi_period_eq_of_return`, using `IsJacobiFieldOn.comp_affine_of_eqOn` and `eq_of_eq_of_alongCurveWithin_eq`), gives J(t+T) = J(t) after transport.
  - Pairing with the holonomy gives y(t+T) = σy(t). The derivative relation follows from differentiating that identity, and the nonzero initial data follow from w₀ ≠ 0.
  - The node uses scalar ODE uniqueness for y here; the Lean uses vector Jacobi uniqueness for J. Both are valid. The marked period T is used throughout, with no primality.
- Every frozen input the proof cites states the case used. `MarkedOrbit` supplies `apply_period`. `HasMultiplier` is used only through its iff lemma at a regular box built here. `geodesicFlow`/`baseProjection` supply `flow_is_velocity` and the geodesic property.

### 4. Lean names and API: no issue

- The provider name `GrassmannianYangyang.Provider.periodicJacobi` and module match the node front matter. The frozen body is `Provider.periodicJacobi g γ h`.
- `check-names` resolves all 8 names in the node.
- The helper declarations are `private`, except `GrassmannianYangyang.Provider.PeriodicJacobi.exists_fixed_normal_data`, which is public. Its public signature is a clean statement of Step 1.
- The two shared Library modules the provider imports (`Library.Dynamics.OrientationCoverEquivariance`, `Library.Jacobi.ClosedGeodesics`) predate the freeze. They are shared project library, imported by several other providers and libraries (for example PrimePeriodsUpstairs, LiftingPeriodicOrbits, Library/Jacobi/Segment), and are not package-only helpers. So they do not trigger the chronology rule.

### 5. Chronology: no issue

`git log` of the node, frozen and provider files:
1. `697361297` specify/expand
2. `dfea1a093` statement
3. `c8f90fe00` statement review PASS (02:42:57)
4. `13e6972d5` freeze (02:44:08)
5. `c5505a1fc` expansion review PASS (03:06:21)
6. `c04fbfb48` provider, the first commit of both provider modules (03:28:19)
7. `485cb81ed` link/formalized (03:29:32)

The provider was added after the freeze, and the frozen module changed only to import and link the provider (manifest freeze-to-current).

### 6. Non-blocking remarks (nits)

- The node's Step 2/3 prose solves the scalar equation first, and the provider solves the vector equation first. The Lean correspondence paragraph already says so, so no change is required.
- The stub's symplectic field is unused by this consumer. That is harmless. It is noted only because the conditional label would stay the same even with a weaker stub.

## What I did not check

- I did not recompile or rerun the build, linters or axiom audit. I relied on the manifest rows (BUILD/quality/holes PASS) and the `--lean` report.
- I did not re-verify the Contreras PDF text against the stub. That was settled by statement review v3 (`ctx_3541524a39d7`), which I took as given.
- I did not check the proofs of the imported library lemmas (`hasMultiplier_iff`, `Planar.multiplier_ofReal`, `parallel_tangent_frame`, `exists_surface_flowBox` dependencies, TauCeti Jacobi existence/uniqueness). Lean checks them, and they are outside this package's scope.
- I did not check the consumer GE-S5-periodic (statement-frozen, not a target).
