# angular expansion review v4: GE-S4-short, GE-S4-first, GE-P4.3

## Provenance

- **Reviewer:** Dispatch `ctx_2b1739e0002f`, Task `task_d2a9234775bf`.
  - Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage expansion.
  - `$ORCA_TERMINAL_HANDLE` reads `structworker_555e9c27-7f29-449e-9134-4a08d936ff88`, which is not a `term_…` handle, so the Review log lines use the Dispatch id.
  - I authored nothing in package angular and supplied no proof contribution.
- **Candidate commit:** `2e490b74c2029420caa974160ffc06c95c80c107`. The main checkout HEAD is `3502a0b6b00eb69cc6ec9b1deccb8f0bf5c69225`.
- **Candidate blob sha256:** computed with `git show 2e490b74c2029420caa974160ffc06c95c80c107:<path> | shasum -a 256`. The working-tree files give the same values, and all three match the Task.
  - `blueprint/nodes/GE-S4-short.md`: 7e6d057a1c772a4677d040a6793b84f6c90eb50b1ce4485907e904a993d47ef7
  - `blueprint/nodes/GE-S4-first.md`: ec2c0c3bdcc33aedeaf45127ceaba3d5629eb56081d06db37b831c41b1b0132b
  - `blueprint/nodes/GE-P4.3.md`: 21aa9ae81a4ba282117b9b321885f5f130219b99dddcc9db7e24ce31933e8809
- **Layout gate:** `check_blueprint.py --proof-layout GE-S4-short GE-S4-first GE-P4.3` printed `ok … Proof layout as the sketch gate requires` for all three nodes and exited 0.
- **`--review` probe:** `check_blueprint.py --review GE-S4-short` failed with "module file(s) not found", because the checker looks outside `formalization_Yangyang/`. I therefore read the frozen Lean files directly under `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/`.

## Verdicts

| Node | Verdict | Blocking findings |
| --- | --- | --- |
| GE-S4-short | **FAIL** | S1 |
| GE-S4-first | **PASS** | none (F1 is a nit) |
| GE-P4.3 | **PASS** | none (P1 is a nit) |

## Sources read (frozen Lean statements)

- Targets: `ShortIdentity.lean`, `AngularLowerBound.lean` (v2, which now quantifies over the disk covering) and `AngularRigidity.lean`.
- Inputs:
  - `EndpointCurrent.lean`: bodies of `lifted`, `transverse` and the endpoint graph.
  - `ActualCrossingIntersection.lean`, `LinkedCrossingCriterion.lean`, `UniqueCrossing.lean`, `TransverseDisintegration.lean`, `CrossingFatou.lean`, `AngularMaximum.lean` and `Crofton.lean`.
  - `CurrentIntersection.lean`: the body of `linked`.
  - `UniversalCoverMinimization.lean` (GE-S4-min), for context on S1.
- TauCeti at `c7c4564a2d2b` (`/Users/yli68/Documents/AI4Math/Tau_Ceti/c7c4564a2d2b`):
  - `isLocalDiffeomorphOn_prodMk_proj_riemannianExp` and `injOn_prodMk_proj_riemannianExp` (Geodesic/Exponential/VariableBase.lean). Their hypotheses are `∀ q ∈ W, ball 0 r ⊆ expDomain`, `IsLocalDiffeomorphOn` on `ball 0 r`, and `InjOn` on `ball 0 r`.
  - `isNormalDomain_ball_of_lt_injectivityRadiusAt` (Geodesic/InjectivityRadius/Basic.lean:110; hypotheses `0 < r` and `ofReal r < injectivityRadiusAt p`).
  - The `IsNormalDomain` fields `subset_expDomain`, `injOn` and `isLocalDiffeomorphOn` (Geodesic/Normal/Basic.lean:127).
  - `riemannianLog := invFunOn (riemannianExp p) U` (Normal/Basic.lean:449).
- Paper: `paper/sections/04-currents.tex:274-286`.
- Previous review: `campaign/reviews/angular-expansion-v3.md`.

## GE-S4-short: FAIL

### Checked and correct

- **Step 1.**
  - The unfolding of `(endpointCurrent g p hp).2.2` and `.2.1` matches the Lean body: `τ`, `ends`, `initial`, the a.e. lift and earliest-time clause, `lifted ν ((τ.prod volume).map Ψ)`, and `τ.map ends = α`.
  - The section `W` (`W_k := V k \ ⋃ j<k, p⁻¹(p '' V j)`, using `IsCoveringMap.isOpenMap`) is Borel and has exactly one point over each `x`. Minimality of `k` and `InjOn p (V k)` give this.
  - Every hypothesis of `actualCrossingIntersection` is available from the target's binders, including `represents ν τ ends α.val`, and its `crossings` set is quoted correctly.
- **Step 2.**
  - `Inc` is closed.
  - `G` is Borel. `Prod.fst` is injective on `G` by `(hits s z₁ z₂).Subsingleton` (`uniqueCrossing` needs `χ`, `hg` and `Short s`, which are all available). Lusin–Souslin applies on the standard Borel space.
  - `SigmaFinite lift` follows from the open-sheet identity evaluated at `univ`.
  - The coordinate swap and Tonelli are correct.
  - On `good × good`, `γ_{c t, Φ t (initial c)} u = c (t+u)` holds by unique lifting.
  - For the time fibre `Ioo (s₁-s) s₁ ×ˢ Ioo (s₂-s) s₂`, the uniqueness of the crossing pair comes from `linkedCrossingCriterion` once `range c₁ ≠ range c₂` is known (see S1).
  - Converse bullet: equal ranges give equal ends, because the boundary limit points of the closure of the range are `{a, b}`. `(q, q) ∉ linked` because the `det(b-a)(c-a)·det(b-a)(d-a)` product vanishes when `{c, d} = {a, b}`. This matches the `currentIntersection` body. `|dot| < 1` gives `0 < sine`.
  - No `1/4` factor appears, because `τ` is oriented and `τ.map ends = α`, matching `GE-S4-actual`. This Open issue is correctly classed as `filled`.
- **Step 3.**
  - Image, injectivity and surjectivity of `Π : L_W → H` are correct.
  - The sheetwise identity is correct. Restricting to `V j`/`V k` tubes, using `Measure.map_prod_map` with the open-sheet identity, and the identity `Π⁻¹(Π '' A) ∩ tube ∩ Inc² = A` (from injectivity of `Π` on `tube ∩ Inc²`) give `(lift.prod lift) A(j,k) = (ν.prod ν)(Π '' A(j,k))`.
  - The countable disjoint sum is correct.
- **Step 4** is immediate.

### Findings

**S1 (blocking): Step 2's claim `range c₁ ≠ range c₂` is not justified as written.**
- **What the node says.** The forward bullet needs `range c₁ ≠ range c₂` in order to apply `linkedCrossingCriterion`. It justifies this with: "if the two unit-speed lifted geodesics had the same range and met at `c₁ s₁ = c₂ s₂`, geodesic uniqueness would make their velocities equal or opposite".
- **Why the inference fails.** It is invalid unless lifted lines are injective (and proper).
  - A lifted line with a transverse self-crossing at `P` would give `c₂ := c₁` (or a time shift of `c₁`): same range, a transverse meeting, `sine > 0`.
  - Such pairs carry `τ ⊗ τ` mass when `τ` has atoms, for example for closed-geodesic currents.
  - For such a pair the `L_W`-fibre is nonempty, but `(c₁, c₂) ∉ crossings`, because equal ends are not linked.
  - So the fact the node omits is exactly what makes the identity true. A worker cannot get it from "geodesic uniqueness".
- **The needed facts are already in the proof inputs.** The frozen `transverseDisintegration` (`GE-S4-lift`), applied with the `deck_disk` built in Step 1, gives two things:
  - `∀ c, isLine c → ∀ t, c t = c 0 → t = 0`. Applied to the time-shifted line `c (· + t₀)`, which is an `isLine` with vector `Φ t₀ v`, this makes every lifted line injective.
  - A time bound on returns to compact sets, which makes lifted lines proper.
- **Required fix.** Insert this argument:
  - Suppose `range c₁ = range c₂` and `c₁ s₁ = c₂ s₂ = P`.
  - For small `u`, write `c₂ (s₂ + u) = c₁ (t_u)`. By the compact-set time bound, `t_u` is bounded. By injectivity, every limit point of `t_u` equals `s₁`, so `t_u → s₁`.
  - Project by `p`. Apply the `Short s` uniqueness clause at the common base point, to `Φ s₂ w` and to `Φ s₁ v` or `reversal g (Φ s₁ v)` (depending on the sign of `t_u - s₁`), with small positive times. This gives `Φ s₂ w = ± Φ s₁ v`, so `sine = 0`, a contradiction.
  - Also bridge `isLift` in `linkedCrossingCriterion`, `UniversalCover.proj (e.symm (c t)) = p (c t)`, via `p (e x) = UniversalCover.proj x` (see N2).
  - Alternatively, cite GE-S4-min (`universalCoverMinimization`, audited) and add it to `proof_inputs`. That route requires the pulled-back metric on the disk, so the GE-S4-lift route is cheaper.

**N1 (nit).** Step 1 applies `GE-S4-lift` only to "confirm" uniqueness of `lift` and `τ`, which nothing uses. After the S1 fix, cite its first two conjuncts explicitly. Its hypotheses are `deck : FundamentalGroup M o →* (disk ≃ₜ disk)` with `deck δ (e x) = e (δ • x)`, which `deck_disk` provides.

**N2 (nit).** `linkedCrossingCriterion` states `isLift` through `UniversalCover.proj (e.symm (c t))`, while the node uses `p (c t)`. The one-line bridge from `p (e x) = UniversalCover.proj x` should be stated.

**N3 (nit).** Measurability of `Ψ (c, t) = (c t, Φ t (initial c))` with respect to `borel C(ℝ, disk) ⊗ borel ℝ` needs second countability of `C(ℝ, disk)` (compact-open topology, `ℝ` locally compact and second countable, `disk` second countable). That gives `borel (paths × ℝ) = ` the product σ-algebra. State this.

**N4 (nit).** Joint continuity of `(y, z, t) ↦ γ_{y,z} t` on `Inc × ℝ` is sketched ("iterating … over finitely many small steps"). It is standard; the provider can use homotopy lifting for covering maps instead.

## GE-S4-first: PASS

### v3 findings

- **Q1 (v3, blocking): resolved.**
  - Step 2 now obtains `IsNormalDomain 𝓘(ℝ,B) M q (ball 0 r_inj)` for every `q`. It uses `isNormalDomain_ball_of_lt_injectivityRadiusAt` with `ofReal r_inj < injectivityRadius ≤ injectivityRadiusAt q`.
  - It feeds the fields `subset_expDomain`, `isLocalDiffeomorphOn` and `injOn` into `isLocalDiffeomorphOn_prodMk_proj_riemannianExp` and `injOn_prodMk_proj_riemannianExp` with base set `univ`. I checked these hypotheses against the TauCeti source.
  - An injective local diffeomorphism is an open embedding, so `(proj, exp)` is a homeomorphism from the tube onto its open image. By `exists_riemannianExp_eq_and_norm_eq_dist`, that image contains `{dist < r_inj}`.
  - `riemannianLog = invFunOn exp_q (ball 0 r_inj)` agrees with the inverse there, by injectivity. So `ξ`, and hence `z(x, w)`, is continuous on all of `W`.
- **Q2 (v3): resolved.**
  - `V i := {y | r_cov < infDist y (U i)ᶜ}` is open.
  - The `U i = univ` case is handled separately (`V i := univ`). This is correct, because `infDist y ∅ = 0`.
  - The inclusion `ball y r_cov ⊆ U i` and the covering claim (from `r_cov ≤ λ/2 < λ`) are both proved.
  - `r_cov := min (λ/2) r_inj` keeps `r_cov ≤ r_inj`.
- **N2 (v3): resolved.** Step 3.4 now cites `ENNReal.mul_le_mul_iff_right`.

### Interface v2

- The frozen `angularLowerBound` now quantifies over `(e, p, hp, …, deck, boundary, action, …, α, hα, D)`, exactly as `shortIdentity` v2 does.
- Step 3.1 passes them through, and the `Short s` from Step 1 matches `shortIdentity`'s `Short`, `hits` and `crossing` lets.
- `crossingFatou` uses the same `Short`, `hits` and `crossing` (with `ν.toMeasure`).
- Steps 1 and 2 (grid normal field) are otherwise unchanged from v3, where they were checked.

### Findings

**F1 (nit).** The Outline still names the disk model `(q, hq, A, Bdy, act)` and writes `act`, while Step 3 and the frozen target use `(e, p, hp, deck, boundary, action)`. v3 nit N3 (coercions to `S`) is now partly addressed in the `J i` definition.

## GE-P4.3: PASS

- **Step 1.**
  - The `angularLowerBound` v2 argument tuple matches the frozen binders.
  - `angularMaximum` takes `(ν : Measure S)`, `κ`, `IsFiniteMeasure` (an instance for a `FiniteMeasure` coercion), `hr`, `hi`, `hm`, `hk`, `hd` and `hf`. Its `energy` and `J` agree with the target's `J`, because both use the same `dot` and `sine`.
  - `A₀.real univ = (area g).mass` holds by `rfl` up to the coercion (see P1).
- **Step 2.**
  - `S` is standard Borel and nonempty.
  - `ρ := ν.map (pBase, id)` is finite with `ρ.fst = A₀` and `ρ.snd = ν`.
  - `ρ.condKernel` is Markov, and `ρ.fst ⊗ₘ ρ.condKernel = ρ`. Taking the `snd` marginal gives `A₀.bind κ = ν`.
  - Fibre concentration follows from the closed graph and `lintegral_eq_zero_iff`. This route is correct, and it legitimately avoids GE-S2-disint (Open issue `filled`).
- **Step 3.**
  - `crofton` is applied with `C := α` and `hC`. Its first conjunct gives `toReal = (2/π)·mass > 0` (`area_ne_zero`), which rules out `⊤`.
  - Combining this with Step 1 for the Step 2 kernel and with `0 ≤ J` gives `J = bound`.
  - The fourth conjunct of `angularMaximum` then gives `(ν : Measure S) = unnormalizedLiouville g`, and `toMeasure_injective` finishes.
  - The conditionality on GE-X-liouville through GE-S4-crofton is recorded on the node.

### Findings

**P1 (nit).** `ENNReal.toReal_coe` (Step 1) does not exist at the pinned Mathlib. The correct name is `ENNReal.coe_toReal` (`((r : ℝ≥0) : ℝ≥0∞).toReal = r`, Basic/ENNReal/Basic.lean:295, `rfl`).

## Name check on the node files

`check_blueprint.py --check-names ../blueprint/nodes/GE-S4-short.md ../blueprint/nodes/GE-S4-first.md ../blueprint/nodes/GE-P4.3.md`, run from `formalization_Yangyang/`, reported 91 distinct names: 83 found and 8 unresolved. The Lean probe failed on a TauCeti import, so nothing was resolved by probe. The 8 unresolved names:

- `pBase`: a local `let` in the frozen statements.
- The three `Provider.*` names: planned declarations, expected to be absent.
- `csInf_le`, `le_csInf` and `Tendsto.liminf_eq`: confirmed to exist by grep in v3.
- `ENNReal.toReal_coe`: does not exist (P1).

## Not checked

- No Lean was compiled and no proof experiments were run.
- I did not re-derive GE-S4-first Step 1 and the grid normal-field construction, which are unchanged from v3.
- I did not verify the proofs of any proof inputs, only their frozen statements.
- I did not resolve the `--review` probe's path problem. The frozen statements were read directly from source.
- The existence claims for TauCeti and Mathlib names come from grep and the checker's source scan, not from a Lean probe.

## Name check of this report

`check_blueprint.py --check-names ../campaign/reviews/angular-expansion-v4.md`, run from `formalization_Yangyang/` on the text above this section, reported 40 distinct names: 33 found and 7 unresolved. The Lean probe failed on a TauCeti import. The 7 unresolved names:

- `deck_disk`, `isLine` and `pBase`: local names from the node or the frozen `let`s.
- `ENNReal.toReal_coe`: the non-existent name reported in P1.
- `csInf_le`, `le_csInf` and `Tendsto.liminf_eq`: confirmed to exist by grep in v3.
