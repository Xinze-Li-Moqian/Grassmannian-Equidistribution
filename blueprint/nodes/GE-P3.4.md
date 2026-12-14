---
id: GE-P3.4
kind: proposition
status: accepted
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · overleaf/sections/03-conjugate-points.tex:93-98 · paper/sections/03-conjugate-points.tex:159-164 · paper/sections/03-conjugate-points.tex:166-199"
package: analytic
statement_inputs: [GE-D2-index, GE-D2-KS, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-saturate, GE-S3-transverse, GE-S3-factor, GE-S3-continue, GE-S2-liouville, GE-S3-realize, GE-S3-stable, GE-D1-area, GE-D1-base, GE-D2-mode, GE-D2-wave]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticRigidity
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticRigidity
provider_target: GrassmannianYangyang.Provider.analyticRigidity
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticRigidity
layer: paper
lean_fingerprint: n1:00000000a2eb2ea0
---

# GE-P3.4: Proposition 3.4 · Analytic rigidity

## Statement

Let $g$ be a real-analytic metric on a closed connected oriented
surface. Suppose its geodesic flow has a hyperbolic periodic orbit
$\Gamma$ admitting a negative compactly supported index variation
and a transverse homoclinic. Then $\mathcal P_g=\{\mathfrak{m}_{g}\}$.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Rewrite `GrassmannianEquidistribution.SmoothMetric.proposition34` and adapt `ExternalInputs.proposition34` using paper/sections/03-conjugate-points.tex:159–199. Keep a single positive part and a single straightened chart throughout.

### Step 1: Realize the positive part near the full marked orbit

Justification: Fix μ∈P_g. From [GE-S3-realize](GE-S3-realize.md) retain u, Part μ u, weak invariance from Expansion, the positive wavefront condition and local analytic representatives at negative tests. Put p=a.point. At φₜp use bₜ(s)=b(s+t). It is smooth and compactly supported, and changing integration variable by t gives normalIndex g (φₜp) bₜ = normalIndex g p b < 0. Take the union V of the resulting open neighborhoods. On overlaps the representatives agree, since a nonzero difference could be rotated to have positive real part on an open patch and paired with a nonzero nonnegative smooth bump against Liouville probability. Glue them to f there, zero elsewhere. A partition of unity over each compact test support gives RegularOn u V f.

### Step 2: Evaluate on the two weak manifolds

Justification: Apply [GE-S3-saturate](GE-S3-saturate.md) to u, a, V, f and the distribution and transport assertions. On the open saturation W we get an analytic representative F. It takes the value c=f(p) at every point approaching the orbit in either time direction. In particular p∈W and F(p)=c. By [GE-S3-stable](GE-S3-stable.md) at the given hyperbolic marked period choose e with the full analytic slice and trapping conclusions. Use this exact e and those conclusions with [GE-S3-transverse](GE-S3-transverse.md) and the transverse homoclinic hypothesis to obtain injective nonzero xₙ→0 and the corresponding arcs dₙ.

### Step 3: Verify both hypotheses of analytic division

Justification: Put H(y)=F(e.slice y)−c. This is analytic near zero since the slice is analytic in the ambient tangent bundle and analytic angular coordinates restrict from local analytic coordinates there by normalization of nonzero vectors. At parameter zero each dₙ gives H(xₙ,0)=0 by backward approach. Thus x↦H(x,0) vanishes near zero by the one-variable identity theorem. For each n the second coordinate of dₙ has nonzero derivative at zero and value zero there, so for all sufficiently small nonzero parameters it is nonzero. Its nearby slice points approach the orbit backwards, hence H vanishes on those arc points. Continuity places (xₙ,0) in the closure of the off-axis zeros. Since xₙ→0 through punctured points this gives the frequent hypothesis of [GE-S3-factor](GE-S3-factor.md). Conclude H vanishes near zero.

### Step 4: Pass from the slice to an open box

Justification: Shrink the coordinate product around zero so that its image under the inverse flow box lies in W and the section values equal c. Its points are φₜ(e.slice y) for small times and transverse coordinates. To see pointwise invariance, on a compactly supported smooth test in W differentiate its flow pullback in the smooth topology and apply weak invariance. Derivatives of all orders converge uniformly on compact charts by joint smoothness, giving zero derivative of the pairing. Thus the pairing is constant in time. By [GE-S2-liouville](GE-S2-liouville.md) the reference probability is flow invariant, so F composed with any time map represents u on the same invariant W by change of variables. Uniqueness on overlaps as in Step 1 gives equality pointwise. Hence F=c on the open box, which contains p.

### Step 5: Apply continuation in the given normalization

Justification: Restrict the representation to this box and replace F there by the constant c. Supply [GE-S3-continue](GE-S3-continue.md) with Part μ u and the strict vertical inequality projected from the wavefront conclusion in Step 1. It yields μ=m_g. Thus P_g is contained in the singleton. Conversely [GE-S2-liouville](GE-S2-liouville.md) supplies m_g∈P_g, proving equality.

## Lean correspondence

The provider realizes one positive part, translates the negative test along the marked orbit,
and glues its analytic representatives using smooth bumps and a finite partition on each test
support. Saturation, the straightened saddle chart, transverse arcs, and analytic division use
the corresponding frozen inputs. The provider uses weak transport with the invariant Liouville
measure to carry constancy from the slice to an open flow box, then applies frozen continuation.

- Adapt the proof of `GrassmannianEquidistribution.SmoothMetric.proposition34` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Proof.lean:40` at `836d63c` using the registered step interfaces.
- Adapt the external-input assembly in `ExternalInputs.proposition34` from `formalization/ExternalInputs/AnalyticApplications.lean:117` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_7879e92611a3 | scope: expansion | verdict: pass | campaign/reviews/analytic-P3.4-expansion-v1.md
- 2026-12-14 | reviewer: ctx_53f809a0fbb8 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-analytic-rigidity-acceptance.md
