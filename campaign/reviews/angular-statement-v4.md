# angular-statement-v4: independent statement review of GE-P4.3, GE-S4-short (v2), GE-S4-first (v2)

## Reviewer and scope

- Reviewer identity: `ctx_014c138374af` (Dispatch). Orca session `41d15eda-e9a7-4996-973f-6c4b180a53e8`, Task `task_850ef2861c0e`. Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage statement.
- Independence: I authored nothing in the angular package and made no proof contribution.
- Scope: `statement` (before the freeze). This review gives no verdict on any proof.
- Candidate commit: `f31cecbaabf73b073b7693c01ae731d6dee2ceaf` (contained in main HEAD `e2a042ebfd4a`). In the working tree all six target files are byte-identical to the candidate blobs (checked with `cmp` against `git show`).
- Source: `paper/sections/04-currents.tex:249-286, 354-370`. Standing assumption at `04-currents.tex:3`: "Throughout this section $\chi(M)<0$".

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit f31cecbaabf73b073b7693c01ae731d6dee2ceaf ...`:

```
sha256 b663913818d6005129f57aa3927742fd7190b8389c9a4271c9eb34f05182e364  blueprint/nodes/GE-P4.3.md
sha256 7662e5033f57a3caeab2c9a84fc1e7adff36fd400a3936a759d444a2ba21a63f  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean
sha256 2cb00bdaa67b19200fea2ec566cc0be3baf4c4b5fe7cff68c71927a03107aacb  blueprint/nodes/GE-S4-short.md
sha256 50fb5d7646dca66765101fdcf0a7ffaae177e6f84a1cc1ad18f395fbf6370d01  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean
sha256 86d487321bf2537b9182ba2e0781b4e44dade3a8dc5d630564f252ce0c5b32d3  blueprint/nodes/GE-S4-first.md
sha256 a955fc4ccb48e82ea99b21f890a21f60a84c4d437843d622c3a4db1218022fac  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularLowerBound.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 0c1f4a15c9fbac32c2ca009d12a381906a7ca423d38a785bfebadc4cb4a65f10  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
sha256 e1a786646d95940fca041174dff873d48e573618ec60c3e253c5a4d311e30be9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean
sha256 4da03cc3d7c3d5dc8ee2f51ff11688daf9eb7b64de30b51ae703df0e785c1f85  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean
sha256 c55a75b36a52ef9f7ce305e6293dc269a1cc36e88cd13cddb6e035de2f2fe831  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
sha256 72fb29f3b2c4de1eaaebcebfa9b1894bcacc6b4e38981b134c410687d716cf5d  blueprint/nodes/GE-S5-limit.md
```

The first six match the sha256 values given in the Task.

## Mechanical evidence (my own runs)

From the formalization_Yangyang directory, with `check_blueprint.py --root ../blueprint --review <ID>`:

| Node | Log | Exit | `⋯` count | Header |
| --- | --- | --- | --- | --- |
| GE-P4.3 | `formalization_Yangyang/.lake/logs/angular-statement-v4-GE-P4.3.log` | 0 | 0 | `[statement checked]` |
| GE-S4-short | `formalization_Yangyang/.lake/logs/angular-statement-v4-GE-S4-short.log` | 0 | 0 | `[statement checked]` |
| GE-S4-first | `formalization_Yangyang/.lake/logs/angular-statement-v4-GE-S4-first.log` | 0 | 0 | `[statement checked]` |

- After dropping `WARN` lines, my logs are byte-identical to the pre-generated logs `angular-rigidity-review.log`, `angular-short-v2-review.log` and `angular-first-v2-review.log`.
- Every print is complete: no elisions and no printer fallback.
- The checker flags two operations to confirm as intended:
  - `x / 0 = 0`: the only division is the hyperbolic-distance quotient. Its denominator $\sqrt{(1-|z|^2)(1-|w|^2)}$ is positive on the open disk, so the junk value never arises.
  - `√x = 0 for x < 0`: the only square root of interest is $\sqrt{1-\mathrm{dot}^2}$. On unit vectors $|\mathrm{dot}|\le1$, so the argument is never negative. For vectors over different base points, `dot` is 0 and `sine` is 1, but the fibre hypothesis makes those pairs null.
- WARN, not mine to fix: GE-S4-short and GE-S4-first each print "status statement-specified was set outside --set-status (last logged statement-frozen)". This is a coordinator bookkeeping matter.

## Shared binders (all three targets)

All three targets use the same covering binders `(g h : SmoothMetric B M) (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g) (o : M)`, followed by the auxiliary-disk data `e, p, hp, deck, boundary, action` and their four compatibility hypotheses.

- **Match with the frozen inputs.** These binders are textually identical to the frozen `crofton`, `actualCrossingIntersection` and `linkedCrossingCriterion`, which is the a105 canonical covering. `transverseDisintegration` uses a disk-only `deck` and no metric; that is the currents package's own choice and needs no `h`.
- **Hyperbolic metric.** `2·arsinh(|z−w|/√((1−|z|²)(1−|w|²)))` is the curvature −1 Poincaré distance, since $\sinh(d/2)=|z-w|/\sqrt{(1-|z|^2)(1-|w|^2)}$. This is correct.
- **Universal quantification over the covering data.** The conclusions are claimed for every metric `h` and every compatible `e/deck/boundary/action`.
  - For a hyperbolic `h`, such data exist, so the statements are not vacuous.
  - The intersection number is computed for every Borel fundamental domain `D` of the diagonal action on the linked set. In the source the number is independent of the domain, so this matches.
- **`χ < 0`.** Present as a hypothesis, matching the section's standing assumption.
- **Intersection convention.** `currentIntersection` counts ordered linked pairs ("Both orders are included"). `endpointCurrent` includes both orientations. The source's short-crossing count is consistent with this: ordered pairs of unoriented lines times 4 orientations at weight 1/4 each gives `s²·C(ℓ₁)C(ℓ₂)`. Crofton gives `i(C_g,C_g)=(2/π)A_g`. With uniform $\nu_x$, the angular energy is $\iint|\sin(\theta-\phi)|=2/\pi$, so $J=(2/\pi)A_g$. The normalisations agree.

## GE-P4.3: `angularRigidity` (v1)

| Source (04-currents.tex:249-263) | Lean | Verdict |
| --- | --- | --- |
| $g$ has no conjugate points; closed surface; §4 standing $\chi(M)<0$ | `NoConjugatePoints g`, `surfaceEuler B M < 0`; `finrank B = 2`, compact, T2, connected, second countable | faithful |
| $\nu$ finite on $S_gM$, flow- and reversal-invariant | `ν : FiniteMeasure S`; `map (reversal g) ν = ν`; `∀ t, map (geodesicFlow g t) ν = ν` | faithful |
| $\pi_*\nu = dA_g$ | `map pBase ν = A₀` with `A₀ = area g` | faithful |
| $\mathcal C_g(\nu)$ | `α : (geodesicCurrents action).1` with `(endpointCurrent g p hp).2.2 ν α` | faithful (relation form; existence is a separate theorem, e.g. via GE-S4-lift) |
| $d\nu = dA_g\,d\nu_x$, $\nu_x$ probabilities | for **every** `κ : Kernel M S` with `IsMarkovKernel κ`, `A₀.bind κ = ν`, `∀ᵐ x, ∀ᵐ z ∂κ x, pBase z = x` | faithful; it covers any disintegration, as the Conventions require |
| $\int_M\iint\lvert\sin(\theta-\phi)\rvert\,d\nu_x\,d\nu_x\,dA_g$ | `J = ∫ x, ∫ z, ∫ w, √(1 − dot z w²) ∂κ x ∂κ x ∂A₀` | faithful: on one fibre `dot = cos(θ−φ)`; see the integrability note below |
| $i(\mathcal C_g(\nu),\mathcal C_g(\nu)) \le J$ | `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J` | faithful (ENNReal; J ≥ 0) |
| $J \le \frac2\pi A_g$ | `J ≤ 2 / π * ((area g).mass : ℝ)` | faithful |
| $\mathcal C_g(\nu)=C_g \Rightarrow \nu=L_g$ | `liouvilleCurrent g p hp α → ν = unnormalizedLiouville g`; `unnormalizedLiouville = (area g).mass • liouville g`, which has mass $A_g$ | faithful; the clause sits outside the `∀ κ`, as it should |

**Integrability of J.** If the integrand were not integrable, the Bochner integral would silently return 0. That does not happen here, for three reasons:
- `dot` is Borel on `S × S`. The set where the base points agree is closed because M is T2, `dot` is continuous on it, and it is 0 elsewhere.
- The integrand lies in [0, 1].
- The `κ x` are probability measures and `A₀` is finite.

So `J` is the true angular energy. This is not a junk-value hazard.

**Consumer check.** The GE-S5-limit Step 3 route needs `NoConjugatePoints`, the invariances, the projection, `endpointCurrent … ν_* C` and `liouvilleCurrent … C`, and it obtains `ν_* = unnormalizedLiouville g`. The frozen form supplies exactly this.
- To apply it, a consumer must supply some domain `D`. GE-S5-limit lists GE-S4-domain among its proof inputs.
- The rigidity clause can be proved from GE-S4-crofton, whose `toReal` equality is (2/π)A_g. Combined with `i ≤ ofReal J ≤ (2/π)A_g`, it forces `J = bound`.
- GE-S4-max (`angularMaximum`) then gives `J = bound ↔ ν = unnormalizedLiouville`. That theorem writes `(A₀).real univ`, which equals `(area g).mass` for a finite measure.

**Node text.** The Statement section quotes the source verbatim. The Conventions are correct. The $s$ and $K_\varepsilon$ conventions are shared crossing conventions and do not enter this statement, which is harmless.

**Verdict GE-P4.3: PASS.**

## GE-S4-short: `shortIdentity` (v2)

| Source (04-currents.tex:266, 274-286) | Lean | Verdict |
| --- | --- | --- |
| $0<s<\mathrm{inj}_g(M)/3$ | `Short s := 0 < s ∧ ∃ r > 3s, ∀ z w, pBase z = pBase w → ∀ a b ∈ (0,r), pBase (Φ a z) = pBase (Φ b w) → z = w ∧ a = b` | faithful (see the note below) |
| $\nu$ as in Prop. 4.3 | the same `ν`, `hr`, `hi`, `hm`, `χ`, `hg` | faithful |
| forward length-$s$ segments cross transversely in their interiors | `hits s z w = {t ∈ Ioo 0 s ×ˢ Ioo 0 s ∣ pBase (Φ t.1 z) = pBase (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}` | faithful: open time windows give the interiors; `sine > 0` at a common base point excludes parallel and antiparallel tangents, which is transversality |
| $P_s$ = $\nu\otimes\nu$ mass of ordered pairs | `crossing = (ν.prod ν) {q ∣ (hits s q.1 q.2).Nonempty}` | faithful: ordered pairs, counted once per pair |
| $P_s = s^2\, i(\mathcal C_g(\nu),\mathcal C_g(\nu))$ | `crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α` | faithful |

**The `Short` predicate.** The property "for all x, radial geodesics from x of length < r meet only trivially" says that $\exp_x$ is injective on the punctured r-ball for every x. It holds exactly when r ≤ inj. So `Short s` is equivalent to 0 < 3s < inj, which is the source hypothesis.
- The predicate is textually identical to the one in the formalized GE-S4-fatou, as is `hits`/`crossing`. GE-S4-first can therefore chain the two directly.

**Measurability of the crossing set.** The set is the projection of a σ-compact subset of `S×S×(0,s)²`, so it is Borel. Even if it were not, Lean would evaluate the outer measure, and the identity would still be meaningful.

**Node text.** The second sentence of the Statement ("Each time window has length s, the four orientation weights sum to one and endpoints are null") describes the proof route rather than the claim. It is harmless and could be moved to the Proof section (nit, not a failure). The explicit sentence $P_s=s^2 i$ matches the Lean.

**Verdict GE-S4-short: PASS.**

## GE-S4-first: `angularLowerBound` (v2)

| Source (04-currents.tex:354-357) | Lean | Verdict |
| --- | --- | --- |
| "Together with (short-crossing) this gives the first inequality" | `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J` | faithful |
| $\nu$, disintegration $\nu_x$ | explicit `ν, hr, hi, hm` and `κ, hk, hd, hf` (same as P4.3) | faithful |
| $J$ | the same `dot`, `sine` and `J` as P4.3, textually | faithful |

- The conclusion is exactly the first conjunct of `angularRigidity` for a fixed kernel, with the same binders. GE-P4.3 can therefore use it directly.
- **Node text.** The first Statement sentence ("divide the short-crossing estimate by s²…") is proof-route phrasing (nit). The explicit sentence `i ≤ J` matches the Lean.

**Verdict GE-S4-first: PASS.**

## Findings summary

- No blocking findings.
- Nits, which do not affect the verdicts:
  1. The GE-S4-short and GE-S4-first Statement sections contain proof-route sentences that could move to Proof.
  2. The checker WARN about statuses set outside `--set-status` (GE-S4-short, GE-S4-first) is for the coordinator.

## What I did not check

- Any proof, including the GE-S4-first Proof section, the provider plans, and whether GE-S4-fatou and GE-S4-diff actually compose. I checked only that their `Short`/`hits`/`crossing` bindings match textually.
- Satisfiability of the auxiliary-disk hypotheses beyond the mathematical remark above. That belongs to the currents package's frozen API (a105).
- The existence of the endpoint current and of a fundamental domain `D`.
- The overleaf copy of the source (`overleaf/sections/04-currents.tex`). I compared against `paper/sections/04-currents.tex` only.
- Lean fingerprints: none are recorded yet, because the targets are not frozen.
- No compilation beyond the checker's statement probes.

## Verdicts

| Node | Verdict |
| --- | --- |
| GE-P4.3 (v1) | PASS |
| GE-S4-short (v2) | PASS |
| GE-S4-first (v2) | PASS |
