---
id: GE-X-morse-PotentialGain
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Frame, GE-X-morse-Quasi, GE-X-morse-Potential]
proof_inputs: [GE-X-morse-NearCase, GE-X-morse-CylinderSearch, GE-X-morse-Projection, GE-X-morse-SegmentBetween]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morsePotentialGain
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.PotentialGain
lean_fingerprint: n1:000000009d4bc2bd
provider_target: GrassmannianYangyang.Hyperbolic.Provider.morsePotentialGain
provider_module: GrassmannianYangyang.Library.Hyperbolic.PotentialGain
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-PotentialGain: A shorter interval with sufficient potential drop

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.2, local A/B/C. Deduce a shorter interval and sufficient exponential drop. Reflect the parameter for the right-hand case. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1640). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem morsePotentialGain {X : Type*} [MetricSpace X] {δ η L C u l z r v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {m : X} (hf : QuasiGeodesicOn u v L C f)
    (hcont : ContinuousOn f (Icc u v)) (hF : MorseFrame η u l z r v f p H m) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) ∨
    ∃ s t : ℝ, s ∈ Icc u z ∧ t ∈ Icc z v ∧
      t-s + η / (4*L) ≤ v-u ∧
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧
      morsePotential η L C (t-s) + 22 * η ≤ morsePotential η L C (v-u)
```

## Conventions

Either the existing product already meets the target or the replacement pair loses at least η/(4λ) in span while the potential drop covers the possible product error. The right-dominant case is the reflection of the left-dominant case.

## Proof

Outline. Attain the minima on the two outer intervals. A pair of shallow minima gives the bound directly. Otherwise a finite cylinder search gives a shortening whose exponential decrease pays for the change of Gromov product.

### Step 1: Choose the outer minima and orient the deeper side

Justification: The distance from $f(t)$ to the fixed connector $H$ is continuous on $[u,v]$. Its restrictions to the two nonempty compact intervals $[u,l]$ and $[r,v]$ attain their minima. If both values are at most $55\eta+4C$, NearCase gives the first alternative. Otherwise orient the larger minimum $d$ on the left. If it is on the right, apply the left-oriented argument to the reflected parameter interval $[-v,-u]$, with $f(-t)$ and $p(-t)$. Reflection preserves parameter distances, continuity, the projection and cross-interval bounds, and the Gromov product after swapping the two inputs. The reflected endpoints convert back to the stated order with the same spans. Thus assume $55\eta+4C\le d$ on the left and let $y$ attain the right-hand minimum, at most $d$.

### Step 2: Control the new span and its decay exponent

Justification: Apply CylinderSearch on $[u,l]$, using the frame's projection gap and the lower bound $d$ on the connector distance. Let $k,s,t$ be its witnesses and put $B=2^k d$, $h=t-s$, $w=y-s$ and $T=v-u$. Then $0\le h\le w\le T$ and the new pair is $t,y$, of span $w-h$. The connector distances at $s,y$ are at most $4B-d$ and $d$. The frame bounds the distance between their projections by $20\eta$. The original lower quasi-geodesic inequality, rearranged, gives $w\le\lambda(4B+20\eta+C)$. Because $B\ge d\ge55\eta+4C$, we have $20\eta+C\le(20/55)B$. With $K=11\log 2/(2000\eta\lambda)$ and $\alpha=3/25$ this gives $Kw\le\alpha B\log 2/(5\eta)$.

### Step 3: Use exponential separation to shorten by one length quantum

Justification: In the CylinderSearch output let $Q=0$ for $k=0$ and $Q=8\eta$ otherwise. If $k=0$ then $B=d$; if $k>0$ then $B\ge2d$. In either case $(1-\alpha)(B-55\eta)\ge C/2+Q$. Thus
$B-C/2-Q\ge(1-\alpha)55\eta+\alpha B$.
Write $E=\exp(-(459/50)\log 2)$. Split the exponent at this lower bound and combine the constant part with the factor $\exp((\log 2)/2)$ in CylinderSearch. Monotonicity and Step 2 give $5\eta\le4\lambda E h\exp(-Kw)$. Both exponential factors are at most one, so $h\ge\eta/(4\lambda)$ and hence $w-h+\eta/(4\lambda)\le T$.

### Step 4: Match the potential decrease to the product comparison

Justification: From $Kh\le\exp(Kh)-1$ and $w\le T$ we get
$Kh\exp(-Kw)\le\exp(-K(w-h))-\exp(-KT)$.
The coefficient $M=3200\lambda^2\eta E/\log 2$ satisfies $MK=(22/5)\cdot4\lambda E$. Multiply the last inequality by $M$ and the separation bound in Step 3 by $22/5$. This gives $22\eta\le M(\exp(-K(w-h))-\exp(-KT))$, which is exactly the required drop in potential. The frame comparison at the new pair $t,y$ costs at most the same $22\eta$. Return this pair, or its reflected version, to obtain the second alternative. [AFP Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1612).

## Lean correspondence

The provider `GrassmannianYangyang.Hyperbolic.Provider.morsePotentialGain` unpacks the Morse frame and minimizes distance to its segment on each side. It uses [NearCase](GE-X-morse-NearCase.md) and [CylinderSearch](GE-X-morse-CylinderSearch.md) to obtain either the potential bound or a shorter span with a potential gain of at least $22η$.

## Open issues

- [note] The frozen theorem calls the library provider directly.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
- 2026-12-14 | reviewer: ctx_fa5506dea4e3 | scope: expansion | verdict: pass | campaign/reviews/lead-10-morse-induction-expansion-review.md
- 2026-12-14 | reviewer: ctx_ed832426b875 | scope: acceptance | verdict: pass | campaign/reviews/lead-10-morse-geodesic-chain-acceptance.md
