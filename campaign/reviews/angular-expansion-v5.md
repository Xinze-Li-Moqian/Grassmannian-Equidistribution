# angular expansion review v5: GE-S4-short

## Provenance

- **Reviewer:** Dispatch `ctx_1f448955c689`, Task `task_b913bc431380`.
  - Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage expansion.
  - `$ORCA_TERMINAL_HANDLE` reads `structworker_56a765e5-f347-4555-b0c2-cc407ef62508`, which is not a `term_…` handle, so the Review log line uses the Dispatch id.
  - I authored nothing in package angular and supplied no proof contribution.
- **Candidate commit:** `ff4e764af25daf5e5b666035b580da495a8346e4`, which is also the main checkout HEAD. Its only change is `blueprint/nodes/GE-S4-short.md` (6 insertions, 4 deletions, all in Steps 1 and 2).
- **Candidate blob sha256:** `git show ff4e764af25daf5e5b666035b580da495a8346e4:blueprint/nodes/GE-S4-short.md | shasum -a 256` gives `aa143a2c530bbc68f78bbd0b91f718702c4beb71fdf8e0adad7994a7f8058d40`. The working tree gave the same value before I appended my verdict line, and it matches the brief's `aa143a2c530bbc68…`.
- **Layout gate:** `check_blueprint.py --proof-layout GE-S4-short` printed `ok GE-S4-short: Proof layout as the sketch gate requires` and exited 0.
- **`--review` probe:** `check_blueprint.py --review` on GE-S4-lift, GE-S4-linked, GE-S4-bigon and GE-S4-actual failed with "module file(s) not found", the same path problem as in v4. I read the frozen Lean files directly under `formalization_Yangyang/GrassmannianYangyang/Frozen/`.

## Verdict

| Node | Verdict | Blocking findings |
| --- | --- | --- |
| GE-S4-short | **PASS** | none (N4 carried as a nit) |

## Sources read

- Target: `Frozen/Paper/ShortIdentity.lean`. I checked the `Short`, `hits`, `dot`, `sine` and `crossing` lets and the binders `(e, p, hp, deck, boundary, action, α, D)`.
- `Frozen/Paper/TransverseDisintegration.lean` (GE-S4-lift):
  - Its hypotheses are `deck : FundamentalGroup M o →* (disk ≃ₜ disk)`, `p (e x) = UniversalCover.proj x` and `deck δ (e x) = e (δ • x)`.
  - It defines `isLine c := ∃ z, ∀ t, p (c t) = baseProjection g (geodesicFlow g t z)`.
  - Its first conjunct is `∀ c, isLine c → ∀ t, c t = c 0 → t = 0`.
  - Its second conjunct is `∀ K, IsCompact K → ∃ bound, ∀ c, isLine c → c 0 ∈ K → ∀ t, c t ∈ K → |t| ≤ bound`.
- `Frozen/Paper/LinkedCrossingCriterion.lean` (GE-S4-linked):
  - `isLift v c := ∀ t, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)`.
  - Its hypothesis is `range c ≠ range d`.
  - Its conclusions are the linked iff, `Subsingleton` of the meeting set, and that the meeting vectors are neither equal nor reversed.
- `Frozen/Geometry/Reversal.lean` (`reversal g := g.reverse`) and `Frozen/Geometry/GeodesicFlow.lean` (`geodesicFlow g := g.flow : Flow ℝ _`).
- `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean`:
  - `flow_reverse : g.flow t (g.reverse z) = g.reverse (g.flow (-t) z)` (line 108).
  - `base_reverse : g.base (g.reverse z) = g.base z := rfl` (line 53).
- Previous review: `campaign/reviews/angular-expansion-v4.md`. Diff `git show ff4e764af25d`.

## Comparison with the v4 findings

**S1 (v4, blocking): resolved.** Step 2's forward bullet now proves `range c₁ ≠ range c₂` as follows.

- **Lifted lines are injective.**
  - Step 1 obtains `deck_disk` by restricting `deck` to `disk`. Its defining identity `deck_disk δ (e x) = e (δ • x)` follows from the target's `deck` hypothesis.
  - With `deck_disk`, all hypotheses of `transverseDisintegration` are available from the target's binders.
  - The time shift `c (t₀ + ·)` is an `isLine` with vector `Φ t₀ z`, by `Flow.map_add`. Applying the first conjunct to it gives `Function.Injective c`.
  - This applies to `c₁` and `c₂`, because `good` gives the `p (c t) = pBase (Φ t (initial c))` identity, which is `isLine`.
- **The time bound gives convergence.**
  - `K := c̃₂ '' Icc 0 1` is compact and contains `c̃₁ 0 = P`.
  - The second conjunct, applied to `c̃₁`, bounds every `t_n` with `c̃₁ t_n = c̃₂ u_n`. Such `t_n` exist because `range c̃₁ = range c̃₂` and `u_n ∈ Ioo 0 1`.
  - A subsequence converges to some `t_*`. By continuity `c̃₁ t_* = c̃₂ 0 = c̃₁ 0`, and injectivity gives `t_* = 0`.
  - Every `t_{n_k}` is nonzero, by injectivity of `c̃₂`. So some `k` has `0 < |t_{n_k}| < r`.
- **The `Short s` clause gives the contradiction.**
  - Both cases use `pBase v₁ = p P = pBase v₂` and `u_{n_k} ∈ Ioo 0 r`. This matches the frozen `Short` binder order `(z w) (pBase z = pBase w) (a ∈ Ioo 0 r) (b ∈ Ioo 0 r)`.
  - **Case `t > 0`.** The clause gives `v₁ = v₂`, so `dot v₁ v₁ = 1` on the unit sphere and `sine = 0`.
  - **Case `t < 0`.** `flow_reverse` with time `-t` gives `Φ (-t) (reversal v₁) = reversal (Φ t v₁)`, and `base_reverse` (`rfl`) gives `pBase (Φ (-t) (reversal v₁)) = pBase (Φ t v₁)`. The node states exactly this. Then `reversal g v₁ = v₂`, so `dot = -1` and `sine = 0`.
  - Both cases contradict `0 < sine v₁ v₂`.
- **Result.** The `(c, c)` self-crossing counterexample of v4 is excluded, because lifted lines are injective. The argument uses only the frozen statements and the stated `Short s`.

**N1 (v4): resolved.** Step 1 now cites the first two conjuncts of `transverseDisintegration` explicitly, with the exact Lean form, and applies them to `deck_disk`.

**N2 (v4): resolved.** Step 2 states the bridge `UniversalCover.proj (e.symm (c t)) = p (e (e.symm (c t))) = p (c t)`, which matches the frozen `isLift`.

**N3 (v4): resolved.** Step 2 states the following:
- `C(ℝ, disk)` with the compact-open topology is second countable, because `ℝ` is locally compact and second countable and `disk` is second countable.
- Hence `borel (paths × ℝ) = borel paths ⊗ borel ℝ`.
- Hence `Ψ` is measurable.

**N4 (v4, nit): not addressed, still a nit.** Joint continuity of `(y, z, t) ↦ γ_{y,z} t` on `Inc × ℝ` is still sketched by "iterating … over finitely many small steps". It is standard, and homotopy lifting for covering maps gives it directly. It does not block.

## Unchanged parts

The rest of the Proof does not differ from v4 (`git show ff4e764af25d`). That covers the Step 1 section `W`, the `actualCrossingIntersection` application, `Inc`, `G`, `L_W` measurability, Tonelli, the converse bullet, Step 3 and Step 4. The v4 review checked and accepted all of it. I re-read it against the new Step 2 text and found no inconsistency. In particular:
- The forward bullet now derives `(c₁, c₂) ∈ crossings` and the uniqueness of `(s₁, s₂)` from `linkedCrossingCriterion` after establishing its `range` hypothesis.
- The time-fibre computation then stands as before.

## Minor remarks (non-blocking)

- **R1.** For `deck_disk` to be a `disk ≃ₜ disk`, the inverse must also preserve `disk`. That follows from applying the same identity to `δ⁻¹`. The node mentions only the forward direction, which is enough for a worker.

## Name check

`check_blueprint.py --check-names ../blueprint/nodes/GE-S4-short.md`, run from `formalization_Yangyang/`, reported 25 distinct names: 22 found in sources and 3 unresolved. The Lean probe failed on a TauCeti import, so nothing was resolved by probe. The unresolved names are:
- `isLine` and `pBase`: local `let`s of the frozen statements.
- `GrassmannianYangyang.Provider.shortIdentity`: a planned provider, expected to be absent.

None of these is a finding.

## Not checked

- No Lean was compiled and no proof experiments were run.
- I did not verify the proofs of the proof inputs, only their frozen statements.
- I did not re-derive the parts of the Proof that are unchanged since v4 beyond a consistency read.
- I did not unfold `UnitTangent.reversal` to confirm that it negates the fibre vector, which gives `dot v (reversal v) = -1`. I took this from its docstring ("Negation in the tangent fibre").
- I did not resolve the `--review` probe's path problem.
