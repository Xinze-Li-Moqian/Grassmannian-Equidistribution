---
id: GE-X-morse-NearCase
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.1 (1544–1612)"
package: literature
statement_inputs: [GE-X-morse-Frame, GE-X-morse-Quasi, GE-X-morse-Potential]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.morseNearCase
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.NearCase
lean_fingerprint: n1:0000000067639bc9
---

# GE-X-morse-NearCase: Potential bound when both outer intervals approach the connector

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, case 2.1 (1544–1612). Use two minima and the 12η split. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1544).

```lean
theorem morseNearCase {X : Type*} [MetricSpace X] {η L C u l z r v s t : ℝ}
    (hη : 0 < η) {f p : ℝ → X} {H : Set X} {m : X}
    (hf : QuasiGeodesicOn u v L C f) (hF : MorseFrame η u l z r v f p H m)
    (hs : s ∈ Icc u l) (ht : t ∈ Icc r v)
    (hsH : Metric.infDist (f s) H ≤ 55 * η + 4 * C)
    (htH : Metric.infDist (f t) H ≤ 55 * η + 4 * C) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u)
```

## Conventions

The two supplied parameters in the outer intervals have distance at most 55η+4C from the connector. Their existence in the eventual application follows from compactness and continuity when both minima are small.

## Proof

Outline. Compare the product at the two shallow points to the original endpoint product. The lower quasi-geodesic inequality between the shallow points gives a direct upper bound without a split by their image distance.

### Step 1: Bound the image distance between the two shallow points

Justification: Write $h=d(f(s),f(t))$. Each projection realizes the infimum distance, at most $55\eta+4C$ by hypothesis, and the frame bounds the distance between the projections by $20\eta$. The triangle inequality gives $h\le130\eta+8C$.

### Step 2: Apply the quasi-geodesic bounds and the frame comparison

Justification: The frame puts $s\le z\le t$ and all three parameters in $[u,v]$. The lower estimate between $s,t$ gives $t-s\le\lambda(h+C)$, and the two upper estimates from $z$ give $d(f(s),f(z))+d(f(z),f(t))\le\lambda(t-s)+2C$. Thus twice the product at the replacement pair is at most $(\lambda^2-1)h+\lambda^2 C+2C$. Since $\lambda\ge1$, substitute the upper bound from Step 1. The frame adds at most $44\eta$ to twice the product. The resulting bound is
$130\lambda^2\eta-86\eta+9\lambda^2C-6C\le2(\lambda^2(83\eta+11C/2)-2\eta)$.
The comparison holds from $C\ge0$ and $\eta>0$. Since the span $v-u$ is nonnegative, the exponential correction in the potential is nonnegative, which proves the claim. [AFP Morse_Gromov_Theorem.thy, the shallow case of Morse_Gromov_theorem_aux1](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1544).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 125 Lean lines. Planned dependencies are [Frame](GE-X-morse-Frame.md), [Quasi](GE-X-morse-Quasi.md), [Potential](GE-X-morse-Potential.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_d33e312eda1e | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave4-review.md
