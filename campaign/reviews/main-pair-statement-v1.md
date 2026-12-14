# Independent Statement Review: `main-pair-statement-v1`

## Provenance and Scope

- **Package / Stage**: `main` / `statement` (pre-freeze independent statement review)
- **Targets**: `GE-S1-curves`, `GE-S1-smooth`
- **Candidate commit**: `4ea654120260fe153285c6f9bc9a0ee9d6538521` (`Prepare main statement candidates for review`)
- **Reviewer**: `ctx_50421e8a8b40` (agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session**: Task `task_3daf9c5ac4b0`, Dispatch `ctx_50421e8a8b40`, Orca session `orca_session_id:3a3cc89c-1d99-42bd-a859-3683bc2a11f2`, terminal handle `structworker_b779b074-b48f-4a51-96b0-fffbb7bdcc77`
- **Independence**: This session authored nothing in `main` or in the candidate commit (recorded package authors: `codex`).
- **Date**: `2026-12-13`

## Candidate Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit 4ea654120260fe153285c6f9bc9a0ee9d6538521 blueprint/nodes/GE-S1-curves.md blueprint/nodes/GE-S1-smooth.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExtendTests.lean`:

- `commit 4ea654120260fe153285c6f9bc9a0ee9d6538521`
- `sha256 5706374c48fdb61f95d8cf5ec987bb0ec8cb3a7804567f5443a779cbe08970ca  blueprint/nodes/GE-S1-curves.md`
- `sha256 234441f5a57efd6b75b549bca9640f69a0376ff0f43f3f1055b130b68036baeb  blueprint/nodes/GE-S1-smooth.md`
- `sha256 e586f5016ee3fa9542ae1141cd3601af84d44b0f510a9b614cf1835d7038e9d2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean`
- `sha256 f68c312ae64bc6adfcd9725e8e8af857c5e5ed03ade0fd5b1edf0d7e53a9c0a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExtendTests.lean`

Working-tree diff against `4ea654120260fe153285c6f9bc9a0ee9d6538521` on all four files was empty prior to appending the Review log lines.

## Summary of Verdicts

| Node | Declaration | Verdict | Summary |
| --- | --- | --- | --- |
| `GE-S1-curves` | `GrassmannianYangyang.closedGeodesicOrbits` | **FAIL** | The `↔` formulation places the velocity-lift and arclength-integral equalities on the right-hand side, so the marked-orbit-to-curve direction is not stated (applying `←` to a `MarkedOrbit g` requires already knowing its velocity lift and arclength integral). |
| `GE-S1-smooth` | `GrassmannianYangyang.extendTests` | **PASS** | Exact match to source, Statement, Conventions, marked multiplicity, smooth-to-continuous extension, shared witness, and consumer `GE-S1-generic` / provider `GE-X-liStaffa`. |

---

## Node 1: `GE-S1-curves` — **FAIL**

### Mechanical Check Receipt

Executed in the Lake directory formalization_Yangyang/:
`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-curves`

- Exit code: `0`
- Status: `[statement checked]`
- Elisions (`⋯`): `0` (complete explicit print)
- Statement inputs checked as `audited`: `GE-D1-curve`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`.

### Source and Node Comparison

- **Node Statement** (`blueprint/nodes/GE-S1-curves.md:22-24`):
  > Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.
  >
  > If φ_T z=z, t↦πφ_t z descends to ℝ/Tℤ, has length T, and its arclength integral of each continuous base test equals the time integral over [0,T].
- **Source passages**:
  - `overleaf/sections/01-introduction.tex:25-43`: $\ell_g(\gamma)$ is the length of a closed geodesic counting each traversal (repetitions and self-intersections allowed), parametrized by $g$-arclength.
  - `overleaf/sections/02-preliminaries.tex:64-69`: for $(x,v)\in S_gM$, the complete unit-speed geodesic $\gamma_{x,v}(t)=\pi(\varphi_g^t(x,v))$ satisfies $\gamma_{x,v}(0)=x$ and $\dot\gamma_{x,v}(0)=v$.
  - `paper/sections/01-introduction.tex:47-49`: repetitions and self-intersections are allowed, and each traversal contributes its full length.
- **Lean declaration** (`GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean:29-35`):
  ```lean
  theorem closedGeodesicOrbits
      : letI : R := ⟨g.toRiemannianMetric⟩
        ∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T ↔
        ∃ γ : MarkedOrbit g, γ.period = T ∧
          (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
          (∀ f : C(M,ℝ), (∫ t in (0:ℝ)..T, f (c t)*‖curveVelocity IB c t‖) =
            ∫ t in (0:ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))) := by sorry
  ```

### Findings

1. **[Blocking / FAIL] Missing marked-orbit-to-curve direction.**
   The first sentence and second paragraph of the Statement require that **every** `γ : MarkedOrbit g` produces a closed unit-speed geodesic `c t := baseProjection g (geodesicFlow g t γ.point)` with `IsClosedGeodesic g c γ.period`, velocity lift `(geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)`, and arclength integral equal to the time integral over `[0, γ.period]`.

   In `closedGeodesicOrbits`, packing both directions into `IsClosedGeodesic g c T ↔ ∃ γ, ...` moves the velocity-lift equality and the arclength-integral equality into the right-hand side of `↔`. Consequently:
   - Given a `γ : MarkedOrbit g` and `c t := baseProjection g (geodesicFlow g t γ.point)`, a consumer **cannot** deduce `IsClosedGeodesic g c γ.period`, the velocity-lift equality, or the arclength-integral equality from `closedGeodesicOrbits`, because the `←` direction requires the caller to *already* prove both the velocity-lift equality and the arclength-integral equality as hypotheses.
   - As a logical check, `closedGeodesicOrbits` would still be vacuously satisfied (`False ↔ False`) if `IsClosedGeodesic` never held and `geodesicFlow` were not the velocity lift of its projection; it never asserts anything unconditionally for an arbitrary `γ : MarkedOrbit g`.
   - This directly affects consumer usability (e.g., `GE-T1.1` converting a `MarkedOrbit g` sequence to unit-speed closed geodesics with matching length and arclength integrals).

2. **[OK] Curve-to-orbit direction, marked multiplicity, and surface hypotheses.**
   - The `→` direction (`IsClosedGeodesic g c T → ∃ γ : MarkedOrbit g, ...`) accurately captures the converse: full marked period/multiplicity is preserved (`γ.period = T`, no least-period restriction in `IsClosedGeodesic` or `MarkedOrbit`), the velocity lift matches, and taking `f = 1` in the integral equality gives length `T`.
   - Surface hypotheses (`finrank ℝ B = 2`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `ConnectedSpace M`, `IsManifold 𝓘(ℝ, B) ∞ M`, `BorelSpace M`, no orientability assumption) match Conventions and consumers (`GE-S1-generic`, `GE-T1.1`).
   - `letI : R := ⟨g.toRiemannianMetric⟩` installs the `g`-Riemannian norm on `TangentSpace 𝓘(ℝ, B) (c t)` consistently with `IsClosedGeodesic`.

### Suggested Repair

Split the theorem (or state a conjunction) so both directions have only their true hypotheses:
1. `(∀ γ : MarkedOrbit g, let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point); IsClosedGeodesic g c γ.period ∧ (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧ (∀ f : C(M, ℝ), (∫ t in (0:ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) = ∫ t in (0:ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point))))`
2. `(∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T → ∃ γ : MarkedOrbit g, γ.period = T ∧ (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧ (∀ f : C(M, ℝ), (∫ t in (0:ℝ)..T, f (c t) * ‖curveVelocity IB c t‖) = ∫ t in (0:ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))))`

---

## Node 2: `GE-S1-smooth` — **PASS**

### Mechanical Check Receipt

Executed in the Lake directory formalization_Yangyang/:
`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-smooth`

- Exit code: `0`
- Status: `[statement checked]`
- Elisions (`⋯`): `0` (complete explicit print)
- Statement inputs checked as `audited`: `GE-D1-metric`, `GE-D1-flow`, `GE-D1-orbit`, `GE-D1-projected`, `GE-D1-base`, `GE-D1-normal`, `GE-D1-sphere`.
- Checker notice: division-by-zero (`x / 0 = 0`, verified benign below).

### Source and Node Comparison

- **Node Statement** (`blueprint/nodes/GE-S1-smooth.md:22-24`):
  > Uniform approximation extends convergence on all smooth base tests to all continuous real tests, since each cumulative measure has mass one.
  >
  > For each fixed sequence convergence for all smooth real tests implies convergence for all continuous real tests to normalized area.
- **Source passages**:
  - `overleaf/sections/01-introduction.tex:61-64`: base-equidistributed means `(eq:grassmannian)` holds for all tests depending only on $x$.
  - `paper/sections/01-introduction.tex:55-59`:
    > We call a sequence *base-equidistributed* if (eq:grassmannian) holds for tests depending only on $x$. The right side then equals the normalized area integral. By uniform approximation it suffices to test smooth functions on $M$, since the averages have mass one.
- **Lean declaration** (`GrassmannianYangyang/Frozen/Paper/ExtendTests.lean:29-36`):
  ```lean
  theorem extendTests
      (h : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
        Tendsto (fun n : ℕ ↦
          (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
            f (baseProjection g (geodesicFlow g t (a j).point))) /
            (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
          (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) :
      ProjectedEquidistributed a (baseProjection g) (areaProbability g) := by sorry
  ```

### Detailed Check

1. **Hypotheses and surface conventions**: `B` finite-dimensional real inner product space with `Fact (finrank ℝ B = 2)`, `M` compact, T2, second-countable, connected, smooth (`IsManifold 𝓘(ℝ, B) ∞ M`), `MeasurableSpace M`, `BorelSpace M`, with no orientability assumption. `ConnectedSpace M` supplies `Nonempty M` needed by `areaProbability g`.
2. **Quantifiers and shared witness**: Both `g : SmoothMetric B M` and `a : ℕ → MarkedOrbit g` are fixed before quantifying over smooth tests `f` in `h` and continuous tests `H : C(M, ℝ)` inside `ProjectedEquidistributed a (baseProjection g) (areaProbability g)`. The same sequence `a` is preserved verbatim.
3. **Marked multiplicity and division by zero**: Each `a j : MarkedOrbit g` carries its full marked period `(a j).period > 0` (by `(a j).period_pos`), used identically as the upper integration limit and in the denominator `∑ j ∈ Finset.range (n + 1), (a j).period`. Since `Finset.range (n + 1)` is nonempty for every `n : ℕ`, the denominator is strictly positive for all `n`, so Lean's division-by-zero convention (`x / 0 = 0`) is never reached.
4. **Smooth-to-continuous extension**: `h` assumes convergence for all `ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f` (`f : M → ℝ`) to `∫ x, f x ∂(areaProbability g : Measure M)`. The conclusion `ProjectedEquidistributed a (baseProjection g) (areaProbability g)` unfolds to the exact same limit for all `H : C(M, ℝ)`.
5. **Consumer and provider compatibility**: The hypothesis `h` of `extendTests` matches the conclusion of `GE-X-liStaffa` (`GrassmannianYangyang.externalLiStaffa`) verbatim, and its conclusion matches the conclusion of consumer `GE-S1-generic` (`GrassmannianYangyang.genericBase`) verbatim.

---

## What Was Not Checked

- **Proofs and axiom closure**: Statement-only review; neither `ClosedGeodesicOrbits.lean` nor `ExtendTests.lean` has a proof yet (both are `sorry` statement candidates), and no `--lean` or `--deep` proof/axiom check was run.
- **Full build**: No full Lake build, `lake update`, or `cache get` was executed, and `formalization/` was not edited.
- **Git commit**: Per reviewer role rules in the shared checkout, no Git commit or canonical state update was made.
