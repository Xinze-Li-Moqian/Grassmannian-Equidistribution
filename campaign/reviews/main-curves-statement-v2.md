# Independent Statement Review: `main-curves-statement-v2`

## Provenance and Scope

- **Package / Stage**: `main` / `statement` (pre-freeze independent statement review)
- **Target**: `GE-S1-curves` (`GrassmannianYangyang.closedGeodesicOrbits`)
- **Candidate commit**: `a40617dc2d289058dfc1ee28a42d20e5a03135a7` (`State both directions of the marked orbit correspondence independently`)
- **Reviewer**: `ctx_4e2dc582367f` (agent `antigravity`, model Gemini 4 Neon (Medium), effort `default`, role `reviewer`, stage `statement`)
- **Task / Dispatch / Session**: Task `task_0de14b4aaf34`, Dispatch `ctx_4e2dc582367f`, Orca session `orca_session_id:1de4a7f7-ba81-4370-95d4-2d83f1dd25ab`, terminal handle `structworker_5bd3b8b7-bded-4ba0-89ac-b9953599dd4b`
- **Independence**: This session authored nothing in `main` or in the candidate commit (recorded package authors: `codex`).
- **Date**: `2026-12-13`

## Candidate Receipt Hashes

Computed by `campaign_ops.py receipt-hashes --commit a40617dc2d289058dfc1ee28a42d20e5a03135a7 blueprint/nodes/GE-S1-curves.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean`:

- `commit a40617dc2d289058dfc1ee28a42d20e5a03135a7`
- `sha256 5706374c48fdb61f95d8cf5ec987bb0ec8cb3a7804567f5443a779cbe08970ca  blueprint/nodes/GE-S1-curves.md`
- `sha256 2bc932b5a1b9883e335e082f5e4c7d8261ad26d60dffb28f33d3a8537bd4c06f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean`

Working-tree diff against `a40617dc2d289058dfc1ee28a42d20e5a03135a7` on `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean` was empty. (`blueprint/nodes/GE-S1-curves.md` carried only the prior uncommitted `main-pair-statement-v1.md` Review log line before appending this review's line.)

## Summary of Verdicts

| Node | Declaration | Verdict | Summary |
| --- | --- | --- | --- |
| `GE-S1-curves` | `GrassmannianYangyang.closedGeodesicOrbits` | **PASS** | Replaces the v1 `↔` draft with two explicit implications using their true hypotheses: every `MarkedOrbit g` yields a closed unit-speed geodesic with matching period, velocity lift, arclength `γ.period`, and continuous base-test integral equality; conversely, every `IsClosedGeodesic g c T` yields a `MarkedOrbit g` with period `T`, matching velocity lift, and continuous base-test integral equality. |

---

## Node 1: `GE-S1-curves` — **PASS**

### Mechanical Check Receipt

Executed in `formalization_Yangyang/`:
`python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S1-curves`

- Exit code: `0`
- Status: `[statement checked]`
- Elisions (`⋯`): `0` (complete explicit print; no fallback or truncation markers)
- Statement inputs checked as `audited`: `GE-D1-curve`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-metric`, `GE-D1-sphere`.
- Module imports: only the six frozen statement-input modules (`ClosedGeodesic`, `MarkedOrbit`, `GeodesicFlow`, `BaseProjection`, `SmoothMetric`, `UnitSphere`); no proof imports or links to `formalization/` proofs.

### Source and Node Comparison

- **Node Statement** (`blueprint/nodes/GE-S1-curves.md:22-24`):
  > Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.
  >
  > If φ_T z=z, t↦πφ_t z descends to ℝ/Tℤ, has length T, and its arclength integral of each continuous base test equals the time integral over [0,T].
- **Source passages**:
  - `overleaf/sections/01-introduction.tex:25-43`: $\ell_g(\gamma)$ is the length of a closed geodesic counting each traversal (repetitions and self-intersections allowed), parametrized by $g$-arclength.
  - `overleaf/sections/02-preliminaries.tex:64-69`: for $(x,v)\in S_gM$, the complete unit-speed geodesic $\gamma_{x,v}(t)=\pi(\varphi_g^t(x,v))$ satisfies $\gamma_{x,v}(0)=x$ and $\dot\gamma_{x,v}(0)=v$.
  - `paper/sections/01-introduction.tex:47-49`: repetitions and self-intersections are allowed, and each traversal contributes its full length.
- **Lean declaration** (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedGeodesicOrbits.lean:29-42`):
  ```lean
  theorem closedGeodesicOrbits
      : letI : R := ⟨g.toRiemannianMetric⟩
        (∀ γ : MarkedOrbit g,
          let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
          IsClosedGeodesic g c γ.period ∧
          (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
          (∫ t in (0:ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period ∧
          ∀ f : C(M, ℝ), (∫ t in (0:ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) =
            ∫ t in (0:ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point))) ∧
        (∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T →
          ∃ γ : MarkedOrbit g, γ.period = T ∧
            (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
            ∀ f : C(M, ℝ), (∫ t in (0:ℝ)..T, f (c t) * ‖curveVelocity IB c t‖) =
              ∫ t in (0:ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))) := by sorry
  ```

### Detailed Finding-by-Finding Check

1. **Resolution of `main-pair-statement-v1` failure (marked-orbit-to-curve direction)**:
   - The former `↔` formulation has been replaced by a conjunction of two explicit implications.
   - The first conjunct quantifies unconditionally over `∀ γ : MarkedOrbit g`, sets `c := fun t ↦ baseProjection g (geodesicFlow g t γ.point)`, and asserts all four required conclusions without circular hypotheses:
     1. `IsClosedGeodesic g c γ.period` (positive period `0 < γ.period`, `Function.Periodic c γ.period` so `c` descends to `ℝ / γ.period ℤ`, geodesic equation on `ℝ`, and unit `g`-speed `‖curveVelocity 𝓘(ℝ, B) c t‖ = 1` for all `t : ℝ`),
     2. velocity lift `(geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)` for all `t : ℝ`,
     3. length `(∫ t in (0:ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period` at the same marked period, and
     4. continuous base-test equality `∀ f : C(M, ℝ), (∫ t in (0:ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) = ∫ t in (0:ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point))`.
2. **Converse direction (curve-to-marked-orbit)**:
   - The second conjunct quantifies over `∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T → ...` with only its actual hypothesis `IsClosedGeodesic g c T`.
   - It produces `∃ γ : MarkedOrbit g` with `γ.period = T` (preserving full marked multiplicity without a least-period restriction), matching velocity lift at every `t : ℝ`, and equality of the arclength integral and time integral over `[0, T]` for every `f : C(M, ℝ)`.
3. **Hypotheses, domains, norm instance, and conventions**:
   - Ambient surface hypotheses (`NormedAddCommGroup B`, `InnerProductSpace ℝ B`, `FiniteDimensional ℝ B`, `Fact (finrank ℝ B = 2)`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `IsManifold 𝓘(ℝ, B) ∞ M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`, no orientability assumption) match `Conventions`, `GE-D1-metric`, and both consumers (`GE-S1-generic`, `GE-T1.1`).
   - `letI : R := ⟨g.toRiemannianMetric⟩` installs the `g`-Riemannian metric norm on `TangentSpace 𝓘(ℝ, B) (c t)` consistently with `GE-D1-curve` (`IsClosedGeodesic`), covering all `‖curveVelocity IB c t‖` terms in both conjuncts.
   - No division or natural-number subtraction operations occur in the statement.
4. **Consumer compatibility (`GE-S1-generic`, `GE-T1.1`)**:
   - Both consumers use `γ : ℕ → MarkedOrbit g` with `ProjectedEquidistributed` (time integrals over `(0:ℝ)..(γ j).period`) and the exact same universe-polymorphic surface typeclass bundle. Direction 1 directly converts each `γ j` to a closed unit-speed geodesic with matching period, velocity lift, length, and arclength integrals; Direction 2 provides the exact converse.

---

## What Was Not Checked

- **Proofs and axiom closure**: Statement-only review; `ClosedGeodesicOrbits.lean` is a pre-freeze `sorry` statement candidate, and no `--lean` or `--deep` proof/axiom check was run.
- **Full build**: No full Lake build, parallel build, `lake update`, or `cache get` was executed, and `formalization/` was not edited.
- **Git commit**: Per reviewer role rules in the shared checkout (which also contains unrelated uncommitted campaign files), no Git commit or canonical state change was made; the coordinator integrates.
