# Independent Expansion Review: `special-research-expansion-v1`

## Provenance

- **Reviewer identity (Review log):** `ctx_6ebe638ff15a`
- **Agent / Model / Effort:** `antigravity` / `gemini-4-neon-medium` / `default`
- **Role / Stage:** `reviewer` / `expansion`
- **Package:** `special`
- **Task / Dispatch:** `task_6285365f3552` / `ctx_6ebe638ff15a`
- **Orca session:** `orca_session_id:0566495c-f45d-4a55-96a0-4f841ede1d24`
- **Terminal handle:** `structworker_4906ed9c-9b97-4ba9-a985-372204093bc4`
- **Date:** 2026-12-14
- **Independence:** Authored nothing in package `special` or the target nodes (authored by `codex`).

## Reviewed Artifacts and Committed Receipt Hashes

Computed via `campaign_ops.py receipt-hashes`:

- `GE-S1-nonpositive`:
  - Commit: `4f32867fde467bcc55b5c8ec48241b3200441cea`
  - `sha256 e3c2e1d600765367f72ca303345a6efd62e71284ce6f5988bb862c70d2148b18  blueprint/nodes/GE-S1-nonpositive.md`
  - Command: `campaign_ops.py receipt-hashes --commit 4f32867fde467bcc55b5c8ec48241b3200441cea blueprint/nodes/GE-S1-nonpositive.md`
- `GE-S6-inject`:
  - Commit: `9a365e80339fbebf2dbd3db5835789d61929f79d`
  - `sha256 a67793badd357b6893483d552771192622c118ec5bb584bcd2b465c52df0d4f2  blueprint/nodes/GE-S6-inject.md`
  - Command: `campaign_ops.py receipt-hashes --commit 9a365e80339fbebf2dbd3db5835789d61929f79d blueprint/nodes/GE-S6-inject.md`

## Mechanical Checks

1. `check_blueprint.py --proof-layout GE-S1-nonpositive GE-S6-inject`:
   - `ok GE-S1-nonpositive: Proof layout as the sketch gate requires`
   - `ok GE-S6-inject: Proof layout as the sketch gate requires`
2. `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S1-nonpositive.md ../blueprint/nodes/GE-S6-inject.md ../campaign/reviews/owner-citation-check-v1.md`:
   - `OK check-names: 3 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`
3. Verified `GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible` (referenced in `GE-S1-nonpositive` Step 4) exists at `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27`.
4. Verified `campaign/reviews/owner-citation-check-v1.md` clears `GE-X-RHW`, `GE-X-Han`, and `GE-X-BLP-genusZero` (all PASS).

## Per-Node Verdicts

| Node | Verdict | Summary |
| --- | --- | --- |
| `GE-S1-nonpositive` | **PASS** | All four steps follow rigorously from the frozen statements of `GE-X-RHW`, `GE-X-Han`, `GE-S2-liouville`, `GE-L2.2`, and `GE-S3-project` and match `paper/sections/01-introduction.tex:102-113`. |
| `GE-S6-inject` | **PASS** | All four steps (bilinear weak PDE signs, elementary Fourier-symbol rapid decay, smooth representative recovery, divergence-free integration by parts, and `GE-X-BLP-genusZero` kernel vanishing) are mathematically sound, match the frozen Lean definitions, and are detailed enough for a Lean sketch. |

---

## Detailed Review: `GE-S1-nonpositive` — **PASS**

### Frozen target and inputs checked
- Target: `GrassmannianYangyang.nonpositiveImplication` (`GrassmannianYangyang/Frozen/Paper/NonpositiveImplication.lean`)
- Proof inputs:
  - `GE-X-RHW` → `GrassmannianYangyang.externalRHW` (`ExternalRHW.lean`)
  - `GE-X-Han` → `GrassmannianYangyang.externalHan` (`ExternalHan.lean`)
  - `GE-S2-liouville` → `GrassmannianYangyang.liouvilleMemAdmissible` (`LiouvilleAdmissible.lean`)
  - `GE-L2.2` → `GrassmannianYangyang.orientationDoubleCover` (`OrientationDoubleCover.lean`)
  - `GE-S3-project` → `GrassmannianYangyang.projectUnique` (`ProjectUnique.lean`)
- Supporting frozen definitions checked: `admissible` (`Admissible.lean`, `Paper/Admissible.lean`), `orientationCover` (`OrientationCover.lean`, `OrientationLift.lean`), `surfaceEuler` (`SurfaceEuler.lean`, `Library/GaussBonnet/OrientationCover.lean`), `liouville` (`Liouville.lean`).

### Step-by-step findings
- **Step 1 (Supply ergodicity on the oriented surface):** PASS. On a closed connected oriented surface with `surfaceEuler B M < 0` and `∀ x, g.scalarCurvature x ≤ 0`, `externalRHW g h hk` returns `∀ A, MeasurableSet A → (∀ t, (geodesicFlow g t) ⁻¹' A = A) → liouville g A = 0 ∨ liouville g A = 1`, which matches the `herg` parameter of `externalHan` syntactically. Both are universe-polymorphic in `{B : Type*} {M : Type*}`.
- **Step 2 (Identify the admissible set on this surface):** PASS. For `μ ∈ admissible g`, unfolding `IsAdmissible` supplies `flowInvariant` and `areaProjection` directly to `externalHan g o herg μ`, yielding `μ = liouville g`. Conversely, `liouvilleMemAdmissible g` gives `liouville g ∈ admissible g`, so set extensionality yields `admissible g = {liouville g}`. Reversal invariance is not needed by `externalHan`.
- **Step 3 (Descend in the nonorientable case):** PASS. When `¬Orientable IB M`, `OrientationLift` provides the connected (`OrientationLift.connected`), compact, T2, second-countable (`OrientationLift.secondCountable`), Borel (`OrientationLift.measurable`, `OrientationLift.borelSpace`), canonically oriented (`OrientationLift.canonical`) orientation double cover with pullback metric `OrientationLift.metric g`. The Euler characteristic doubles under the 2-sheeted covering map (`eulerChar_eq_mul_of_isCoveringMap`, hence `surfaceEuler < 0`), and scalar curvature agrees at projected points (`scalarCurvature_pullback_of_isInvertible`, hence `≤ 0`). Applying Steps 1–2 upstairs gives `admissible c.2.2.1 = {liouville c.2.2.1}`, and the last conjunct of `orientationDoubleCover g` (`GE-L2.2`) directly descends this to `admissible g = {liouville g}`.
- **Step 4 (Project the original sequence):** PASS. Retaining `admissible g = {liouville g}` as the first conjunct, applying `(projectUnique g hu a ha).2` (`GE-S3-project`) yields `ProjectedEquidistributed a (lineProjection g) (lineProbability g)` for every base-equidistributed sequence `a`.
- **Paper correspondence:** Matches `paper/sections/01-introduction.tex:102-113`.
- **Non-blocking note:** The `Open issues` text still reads as a pre-freeze proposal for `GE-X-RHW` and `GE-X-Han`, both of which are now created, owner-checked, and statement-frozen in `proof_inputs`.

---

## Detailed Review: `GE-S6-inject` — **PASS**

### Frozen target and inputs checked
- Target: `GrassmannianYangyang.loweringInjective` (`GrassmannianYangyang/Frozen/Paper/LoweringInjective.lean`)
- Proof input: `GE-X-BLP-genusZero` → `GrassmannianYangyang.externalBLPGenusZero` (`ExternalBLPGenusZero.lean`)
- Supporting frozen definitions checked: `verticalModes` (`VerticalModes.lean`), `IsDistribution` and `TestNull` (`Fourier/Functional.lean`), `SmoothTest` and `SmoothAtDirection` (`Fourier/Tests.lean`), `dualMode` (`Fourier/Projection.lean`), `HasMode`, `verticalDerivative`, `flowDerivative`, `horizontalDerivative` (`Fourier/Transport.lean`), `liouville` and `liouville_open_pos` (`Measures/Liouville.lean`).

### Step-by-step findings
- **Step 1 (Obtain two weak equations with the bilinear signs):** PASS. In `Projection.lean`, `dualMode o k f z = ∫ θ, AddCircle.fourier k θ * f (turn o θ z) ∂𝕙` uses character $e^{ik\theta}$ (`AddCircle.fourier k θ` on `AddCircle (2 * π)`). Integration by parts over a full turn gives `dualMode o k (Vf) = -ik * dualMode o k f`. Combining `HasMode o w k w` with complex linearity of `w` (`IsDistribution`) gives `w(Vf) = w(dualMode o k (Vf)) = -ik w(dualMode o k f) = -ik w(f)`, hence `w((V + ik)f) = 0`. Together with the given hypothesis `w((X + iH)/2 · f) = 0`, both weak equations `w(Pf) = w(Qf) = 0` hold with the exact signs $P = V + ik$ and $Q = (X + iH)/2$. The smooth real frame property of $(V, X, H)$ with $H = [V, X]$ is correctly verified.
- **Step 2 (Derive rapid decay for localized tests):** PASS.
  - The finite-order seminorm bound on a fixed compact subset of an `AngularFrame` chart follows cleanly by contradiction against `TestNull` and `IsDistribution` (including the global uniform bound and compact-overlap chain rule).
  - For $E = e^{i\xi\cdot x}$, $\lambda = |\xi| > 0$, $\omega = \xi/\lambda$, the principal symbols $p = i\omega(V)$ and $q = i(\omega(X) + i\omega(H))/2$ satisfy $D = |p|^2 + |q|^2 = \omega(V)^2 + \frac{1}{4}(\omega(X)^2 + \omega(H)^2) > 0$ on $\mathrm{supp}(a) \times S^2$ because $(V, X, H)$ is a real frame.
  - Setting $b = \bar p / D$, $c = \bar q / D$ gives $pb + qc = 1$, and product differentiation yields $P(Eba) + Q(Eca) = \lambda E a + E R_\omega a$ with $R_\omega a = P(ba) + Q(ca)$.
  - Iterating Step 1 gives $w(Ea) = (-1/\lambda)^N w(E R_\omega^N a)$, and uniform bounds on $R_\omega^N a$ together with the finite-order estimate give $|w(Ea)| \le C_N \lambda^{-N}(1+\lambda)^m$ for every $N$, proving rapid decay.
- **Step 3 (Recover a smooth representative):** PASS. Forming $g_a(x) = \sum_{\xi \in \mathbb{Z}^3} (2\pi)^{-3} w(a e^{-i\xi\cdot x}) e^{i\xi\cdot x}$ yields a smooth $2\pi$-periodic function whose bilinear integral against $e^{i\eta\cdot x}$ over $[-\pi,\pi]^3$ equals $(2\pi)^3 c_{-\eta} = w(a e^{i\eta\cdot x})$. Three-dimensional Fejér-kernel approximation converges uniformly in all derivatives, extending $w(a\varphi) = \int g_a \varphi\, dx$ to smooth periodic tests. Taking $a = 1$ on a smaller patch and dividing by the smooth, strictly positive coordinate density of `liouville g` produces local smooth representatives; uniqueness on overlaps follows from `liouville_open_pos` by testing with a nonnegative bump times the complex conjugate of the difference, and a finite smooth partition of unity glues them to a global smooth $F$ with $w(f) = \int F f\, dm_g$.
- **Step 4 (Identify the smooth kernel and conclude):** PASS.
  - In a local positively oriented orthonormal frame $(e_1, e_2)$ with $\nabla e_1 = \alpha e_2$, $\nabla e_2 = -\alpha e_1$, the base divergence of $v = \cos\theta\, e_1 + \sin\theta\, e_2$ at fixed $\theta$ is $\alpha(Jv)$, while parallel transport gives the angular component $-\alpha(v)\partial_\theta$ whose angular derivative is $-\alpha(Jv)$. Hence $\operatorname{div}_{m_g}(X) = 0$, $\operatorname{div}_{m_g}(V) = 0$, and by the Lie-derivative commutator $\operatorname{div}_{m_g}(H) = 0$ (no external Liouville-invariance stub is needed).
  - Integration by parts in the bilinear pairing gives $\int (-VF + ikF) f\, dm_g = 0$ and $-\int ((XF + iHF)/2) f\, dm_g = 0$ for all smooth tests $f$, so $VF = ikF$ and $(XF + iHF)/2 = 0$ pointwise.
  - Instantiating `externalBLPGenusZero g h o k` (`GE-X-BLP-genusZero`) places $F \in K_-$; since $k \ge 1$, `(1 - 2 * k).toNat = 0`, so `Kminus` has a basis indexed by `Fin 0` and therefore $F = 0$, giving $w(f) = \int 0 \cdot f\, dm_g = 0$ for every smooth test $f$.
- **Paper correspondence:** Matches `paper/sections/06-conclusion.tex:115-123` and supplies the elliptic regularity bridge internally as required.
- **Non-blocking note:** The `Open issues` text still reads as a pre-freeze proposal for `GE-X-BLP-genusZero`, which is now created, owner-checked, and statement-frozen in `proof_inputs`.

---

## What Was Not Checked

- Did not re-verify the external arXiv PDFs of RHW, Han, or BLP (already verified by the owner in `campaign/reviews/owner-citation-check-v1.md`).
- Did not compile Lean files, run `lake build`, or write proof sketches/experiments (out of scope for expansion review).
