# angular statement review v3: GE-S4-max, GE-S4-fatou, GE-S4-short, GE-S4-first

- Reviewer: Dispatch ctx_c3792182e845 (Task task_ab7fd2d30daa), agent claude / claude-opus-5-5 / effort medium, role reviewer, stage statement. Independent: authored nothing in package angular.
- Assigning lead: Task task_fabe2c10b51b / Dispatch ctx_45ed61a6f73b (lead Run run_a31edc220654).
- Date: 2026-12-13.
- Reviewed candidate commit: c398cde44650a3a44a6d6bea714eaa721a1adaea (branch formalize-thm11). The working-tree bytes of all eight files equal the candidate blobs (shasum of the working files matches the table below).

## Candidate hashes

Computed by `campaign_ops.py receipt-hashes --commit c398cde44650a3a44a6d6bea714eaa721a1adaea ...`:

```
sha256 1cf0817271fbe1248abfe00adc0db287a60818fb7d3f5c0befb5c5732b048dc2  blueprint/nodes/GE-S4-max.md
sha256 222dec087b2da3867b5674760252677334bc45d538a88d6e548718d9d3247bc9  blueprint/nodes/GE-S4-fatou.md
sha256 6918745d7e16792a5b571bbda619d471b600dc0bf709e42bd2fa1260a3007af9  blueprint/nodes/GE-S4-short.md
sha256 4cad3ff406545bee46b45e89b86fa0a25bc192b8cae7a592ae159d0129298e58  blueprint/nodes/GE-S4-first.md
sha256 63aea56bd7f0dd4c3af0b5795db7643c09afbc2519146428bf5fdcd45c0a58b9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularMaximum.lean
sha256 711bf91095b822990f60e61b30e3c5ce87f7c5ef7fa7842088fb1d59538af6be  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CrossingFatou.lean
sha256 464603fea25802e1240c32bc221ae05eb77641fb2cb63363460aa30a9ec24d8f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean
sha256 b3eefd674fba2cac6ec80f195212633848dbbf0a88addd5aeac9d358dee0dcd2  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean
```

## Mechanical evidence (reused, re-validated)

I did not rerun `--review`. I re-validated the four pre-computed prints with `check_blueprint.py --check-print`:

```
OK formalization_Yangyang/.lake/logs/angular-stmt-GE-S4-max-review.log: 11568 bytes uncompressed, sha256 a21d0352f349ce36e0f058ea2131b0ab5289355d3b6dedad127e742c23ee9ae0; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/angular-stmt-GE-S4-fatou-review.log: 17542 bytes uncompressed, sha256 5526bb710c2c4b8b46e8f1a5aca866399188891228200f94585725cf0c5a3740; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/angular-stmt-GE-S4-short-review.log: 18107 bytes uncompressed, sha256 6e6ed43b56f3bbe7826085529d66630c013fbfda82fadbd0487f516658aa046c; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/angular-stmt-GE-S4-first-review.log: 17002 bytes uncompressed, sha256 0a0f5e3fea98da024285a2f995de4ac33f16c37e187d62612c2f2c27ffafc558; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

Each print ends with the flagged operations divByZero (x / 0 = 0) and `Real.sqrt` of negatives. Both are harmless here. The divisors are `π`, `π * ε ^ 2` with `ε` in `𝓝[>] 0`, and `4 (n+1)^2 - 1 ≥ 3`. The square roots take `1 - dot z w ^ 2`, which is nonnegative for unit vectors by Cauchy–Schwarz (and `dot = 0` off the diagonal of base points).

Source read: `paper/sections/04-currents.tex:243-370` (Proposition `prop:angular` and its proof), plus `:104-160` for the current and the Crofton identity.

Inputs read as Lean: `EndpointCurrent.lean` (GE-D4-push), `CurrentIntersection.lean` (GE-D4-intersection), `GeodesicCurrent.lean` (GE-D4-current), `CrossingJacobian.lean` (GE-S4-jac), `AngularDifferentiation.lean` (GE-S4-diff), `UniqueCrossing.lean` (GE-S4-bigon), `Crofton.lean` (GE-S4-crofton), `UnnormalizedLiouville.lean`, `Geometry/AngularLaw.lean` and `Geometry/Area.lean`.

## GE-S4-max (`GrassmannianYangyang.angularMaximum`): PASS

Source: eq:angular-fourier (04-currents.tex:360-364), the second inequality of eq:angular-bound, and the rigidity statement at :365-369.

- Hypotheses. `ν : Measure S` with `IsFiniteMeasure`, reversal and flow invariance and `ν.map p = A₀`. The disintegration is a Markov kernel `κ` with `A₀.bind κ = ν` and `κ x` carried by the fibre over `x` for `A₀`-a.e. `x`. This is the paper's `dν = dA_g(x) dν_x` with `ν_x` probabilities. The extra `χ < 0` and `NoConjugatePoints g` come from the proposition's standing assumptions. They are harmless.
- Fourier identity. For a.e. `x` and every orthonormal pair `(e, f)` at `x`, `coeff n = ∫ (cos θ - i sin θ)^n dκ x = ν̂_x(n)`, with `θ` the angle in frame `(e, f)`. The sum `Σ_{n≥0} (4/π)|ν̂_x(2(n+1))|² / (4(n+1)² - 1)` has value `2/π - energy x`. Reindexing `n ↦ n+1` gives exactly eq:angular-fourier. `energy x = ∬ √(1 - ⟨z,w⟩²) = ∬ |sin(θ - φ)|`. Every orthonormal frame is quantified, including both orientations. This is correct because a reflected frame conjugates `ν̂_x`, which preserves `|·|²`.
- Bound. `J ≤ 2/π · A₀.real univ`. `area g` is a `FiniteMeasure`, so `.real univ = A_g` with no junk value. This matches the second inequality.
- Equality. `J = bound ↔ κ x = angularLaw g x` a.e., and `J = bound ↔ ν = unnormalizedLiouville g`. `unnormalizedLiouville g = (area g).mass • liouville g` has mass `A_g`, which matches `L_g` (GE-D4-mass). Both directions are true. In the forward direction, equality forces `energy = 2/π` a.e., the even modes vanish, the odd modes vanish by reversal and κ is uniform. In the reverse direction, Haar gives `energy = 2/π`, and `ν = L_g` gives κ uniform a.e. by uniqueness of the disintegration. The paper's "If `C_g(ν) = C_g` then `ν = L_g`" is recovered in GE-P4.3 by combining this with GE-S4-first and GE-S4-crofton. That is a correct decomposition.
- `J` is definitionally the `energy κ` of GE-S4-diff and the `J` of GE-S4-first: the same `dot`, the same `√(1 - dot²)` and the same order of integration.

## GE-S4-fatou (`GrassmannianYangyang.crossingFatou`): PASS

Source: eq:fatou (04-currents.tex:316-323), with `K_ε` and `P_{y→x}` from :288-296.

- `crossing = (ν⊗ν){(z,w) : ∃ (t₁,t₂) ∈ (0,s)², p(Φ_{t₁} z) = p(Φ_{t₂} w) ∧ sine > 0}`. This is the ν⊗ν mass of ordered pairs whose forward length-`s` segments cross transversely in their interiors, so it equals `P_s`.
- `ball ε x y = 1_{d(x,y)<ε} / (π ε²)`, which is `K_ε`. `d` is the infimum of geodesic travel times, i.e. the Riemannian distance on a compact (complete) surface.
- `Transport T`: `T` is jointly measurable and, within some radius `r > 0`, `T x w` is the end of a continuous unit field along a minimizing geodesic from `p w` to `x` that keeps a constant cosine with the geodesic tangent. In dimension two, continuity plus a constant cosine pins down parallel transport. So `kernel T ε z w = K_ε(p z, p w) · |sin∠(v, P_{y→x} w)|`, which is the paper's integrand. The text of `dot`, `sine`, `Short`, `hits`, `d`, `Transport`, `ball` and `kernel` is identical to GE-S4-jac and GE-S4-diff.
- `Short s` (some `r > 3s` with exponential injectivity on the punctured `r`-ball) is equivalent to `0 < s < inj_g(M)/3`.
- ENNReal liminf convention. The right side is `ofReal(s²) * liminf_{ε → 0⁺} ofReal(∫∫ kernel dν dν)` in `ℝ≥0∞`, a complete lattice, so the liminf has no junk value. The integrand is nonnegative and bounded for fixed `ε` (ν finite), so `ofReal` of the Bochner integral loses nothing. The filter `𝓝[>] 0` is countably generated. Its liminf is the minimum over sequences `ε_k ↓ 0` of the sequential liminfs. So "Fatou along any sequence" (paper) is equivalent to the filter form stated here. The pointwise input from GE-S4-jac uses the same filter in `ℝ≥0∞`, so the two compose.

## GE-S4-short (`GrassmannianYangyang.shortIdentity`): PASS

Source: eq:short-crossing (04-currents.tex:274-286).

- `crossing` and `Short s` are as in GE-S4-fatou, and the conclusion is `crossing = ofReal(s²) * i(α, α)` in `ℝ≥0∞`. That is `P_s = s² i(C_g(ν), C_g(ν))`.
- Normalisation. In GE-D4-push, `α = τ.map ends` with `τ` the transverse law on oriented lifted lines, so `α` already sums both orientations, with full mass per sheet and unit-speed `dt`. GE-D4-intersection defines `i(α,α) = (α⊗α)(D)` over ordered linked pairs modulo the diagonal Γ. Hence `P_s = s² (τ⊗τ)(oriented crossing pairs mod Γ) = s² (α⊗α)(D)`. This is the paper's four orientation choices at weight ¼ each, summing to 1. There is no stray factor of 2 or ¼.
- Hyperbolic covering compatibility. Here the data are arbitrary: a countable group `Γ`, a covering `q : disk → M`, an action `A` that is simply transitive on fibres and Poincaré-isometric (`distH = 2 arsinh(|z-w| / √((1-|z|²)(1-|w|²)))` is the curvature −1 disk distance), its closed-disk extension `Bdy`, and the induced `act` on `E`. GE-S4-crofton uses instead `UniversalCover o`, `FundamentalGroup M o`, a homeomorphism `e` that is an isometry for the lifted hyperbolic metric `h`, and `deck`/`boundary`/`action`. The crofton packaging yields this one: take `Γ = π₁(M,o)`, `q = p`, `A` = `deck` restricted to the open disk (isometric because deck maps are `h`-isometries), `Bdy = deck`, and the same `action` on `E`. So GE-P4.3 can instantiate GE-S4-short and GE-S4-first with GE-S4-crofton's data. The current relation `(endpointCurrent g q hq).2.2 ν α` and the transversal type for `D` are exactly the GE-D4-push and GE-D4-intersection objects. The claim for every model and every Borel transversal `D` is the paper's "any" (GE-D4-current, GE-D4-intersection). It is true because the crossing mass does not depend on the model.
- Observation O1 (not a statement defect). The `≤` half of the equality (`P_s ≤ s² i`) needs transverse crossings of lifted lines whose endpoint pairs are not linked (for example lines sharing an endpoint) to carry zero ν⊗ν mass. The paper asserts the equality, so the statement is source-faithful. This is the proof risk that the conditional stubs GE-S6-GB and GE-X-morseTracking address. The consumer GE-S4-first needs only `s² i ≤ P_s`, as the GE-S4-first proof sketch already says.

## GE-S4-first (`GrassmannianYangyang.angularLowerBound`): PASS

Source: the first inequality of eq:angular-bound (04-currents.tex:251-259), obtained at :354-357.

- The hypotheses are those of the proposition plus the GE-S4-max disintegration (Markov `κ`, `A₀.bind κ = ν`, fibre-supported a.e.). The covering, current and transversal data are as in GE-S4-short, and the statement is free of `s` and `T`.
- The conclusion `i(α, α) ≤ ofReal J`, with `J = ∫∫∫ sine dκ_x dκ_x dA₀`, is the paper's first inequality. `J ≥ 0`, so `ofReal` is faithful. `J` is definitionally the `J` of GE-S4-max and the `energy κ` of GE-S4-diff.
- Composition check (not a proof verdict). Fix any `s` with `Short s` and any `T` with `Transport T`. Then GE-S4-short (≥ direction), GE-S4-fatou and GE-S4-diff (`Tendsto` in `ℝ`; `ofReal` is continuous, so the `ℝ≥0∞` liminf equals `ofReal J`) give `s² i ≤ s² · ofReal J`. Dividing by `s² > 0` gives the result. The interfaces match: GE-S4-diff takes `ν : Measure S` and receives `ν.toMeasure`.

## Nits (non-blocking)

- N1. GE-S4-max takes `ν : Measure S` with `IsFiniteMeasure ν`, while GE-S4-fatou, GE-S4-short and GE-S4-first take `ν : FiniteMeasure S`. The two are interconvertible, so GE-P4.3 only needs a coercion.
- N2. GE-S4-max carries the hypotheses `χ` and `hg` (and GE-S4-fatou carries `χ`, `hg` and `Short`) although the statement does not need them. They are satisfiable and match the source's standing assumptions.

## Verdicts

| Node | Declaration | Verdict |
| --- | --- | --- |
| GE-S4-max | `GrassmannianYangyang.angularMaximum` | PASS |
| GE-S4-fatou | `GrassmannianYangyang.crossingFatou` | PASS |
| GE-S4-short | `GrassmannianYangyang.shortIdentity` | PASS |
| GE-S4-first | `GrassmannianYangyang.angularLowerBound` | PASS |

## Not checked

- No proof verdict, no compilation and no `--review` rerun. I relied on the pre-computed prints, re-validated by `--check-print` above.
- I did not check that the frozen input definitions (`area`, `liouville`, `angularLaw`, `endpointCurrent`, `currentIntersection`) themselves match the paper. They are frozen or audited elsewhere and I used them as recorded.
- I did not check the existence of `τ`, `α`, `D` or `T` satisfying the hypotheses. These are consumers' obligations, and the existence of `α` belongs to GE-D4-push's proof obligations.
- I did not open GE-P4.3's eventual Lean statement (not yet written; node status statement-specified). Compatibility with it was judged against GE-S4-crofton's frozen statement only.
