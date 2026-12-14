# GE-S4-linked · determinant preparation

Lead 6 task_0ea9d6c105ee / ctx_e7f43c5d0ffd. Worker task_554a8e27b96a / ctx_48b2b7ad20d5, codex gpt-6.3-astra low, worker_routine prepare pool 0. Author preparation only, no compilation or review. Main 7b9538c40bbc41e7487fce9bfe2e7a172d281d4d. Paths below use formalization_Yangyang, Lean v4.37.0-rc2, mathlib a7bad5ae42e320dcf36ebf887120108d5239c727 and TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909.

Paper §4, paper/sections/04-currents.tex lines 91–102, especially 99–102, uses side change and uniqueness to identify alternation. GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean lines 24–end consumes membership in (currentIntersection action).1. Frozen/Paper/CurrentIntersection.lean lines 27–32 uses existential ordered representatives with sum and product fixed, and D(c)D(d)<0 for D(z)=det(b−a,z−a), det(u,v)=u.re v.im−u.im v.re.

## Suggested child contracts and order

1. For unit a,b,z with a ≠ b, D(z)=0 iff z=a or z=b. The two exact private signatures in GrassmannianYangyang/Provider/Paper/IntersectionFundamentalDomain.lean lines 181–226, 277–281 already cover the forward direction.

- `chordEquation_iff_det {a b w : ℂ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hab : a ≠ b) : w + conj w * (a * b) = a + b ↔ chordDet (b - a) (w - a) = 0`
- `circle_point_chord {a b c : ℂ} (hc : ‖c‖ = 1) (h : c + conj c * (a * b) = a + b) : c = a ∨ c = b`

Use the reverse implication of the first, then the second. Endpoint substitution gives the converse. Both names are private. A future gated implementation can factor them into a common earlier module or follow their local algebra using conjugation and the quadratic with roots a,b. No downstream import is required.

2. For distinct unit a,b produce unit p,q with D(p)>0>D(q). Set u=b−a, r=‖u‖>0, p=r⁻¹ • (Complex.I * u), q=−p and k=det(u,a). Use norm_smul, norm_mul, Complex.norm_I, Real.norm_eq_abs and norm_neg. Coordinate expansion gives det(u,p)=r⁻¹ r²=r. For strictness use the polynomial identity
     
     r² − k² = (u.re a.re + u.im a.im)² = (r²/2)².

The first equality uses ‖a‖²=1 and the planar sum of squares identity. For the second, expand ‖a+u‖²=‖b‖²=1 to obtain dot(u,a)=−r²/2. Thus k²<r², so −r<k<r. The desired values are r−k and −r−k. This includes diameters. A single negative product also suffices since D(p)D(q)=k²−r².

Pinned mathlib coordinate APIs in Mathlib/Basic/Complex/Basic.lean lines 269–271, 311–314, 510 and Mathlib/Analysis/Complex/Norm.lean lines 100, 164 are `Complex.I_mul_re (z : ℂ) : (I * z).re = -z.im`, `Complex.I_mul_im (z : ℂ) : (I * z).im = z.re`, `Complex.smul_re (r : R) (z : ℂ) : (r • z).re = r • z.re` and the corresponding Complex.smul_im, `Complex.normSq_apply (z : ℂ) : normSq z = z.re * z.re + z.im * z.im`, `Complex.norm_I : ‖I‖ = 1`, `Complex.sq_norm (z : ℂ) : ‖z‖ ^ 2 = normSq z`.

3. For a crosscut τ from a to b use TauCeti/Analysis/Complex/Conformal/PrimeEnd/Crosscut/Decomposition.lean lines 336–343, specialized signature of `Path.IsCrosscut.exists_filledHull_union_filledHull_eq_closedBall` with Aγ abbreviating filledHull (range τ ∪ range γ).

`(hτ : IsCrosscut τ (ball 0 1)) : ∃ α β : Path a b, Injective α ∧ Injective β ∧ range α ∪ range β = sphere 0 1 ∧ range α ∩ range β = {a, b} ∧ IsJordanCurve (range τ ∪ range α) ∧ IsJordanCurve (range τ ∪ range β) ∧ Aα ∪ Aβ = closedBall 0 1 ∧ Aα ∩ Aβ = range τ`

Take Sγ=γ '' Ioo (0 : unitInterval) 1. Injectivity with Path.source and Path.target excludes the endpoints. Conversely a preimage of a nonendpoint is neither bottom nor top. Hence the Sγ partition the punctured circle. For each path apply the intermediate value theorem directly to D ∘ γ on the parameter interval. This avoids a separate image-connectedness argument. Mathlib/Topology/Order/IntermediateValue.lean lines 490 and 125–127 provides `isPreconnected_Ioo : IsPreconnected (Ioo a b)` and `IsPreconnected.intermediate_value {s : Set X} (hs : IsPreconnected s) {a b : X} (ha : a ∈ s) (hb : b ∈ s) {f : X → α} (hf : ContinuousOn f s) : Icc (f a) (f b) ⊆ f '' s`. Put the negative value first regardless of parameter order. A zero contradicts step 1. The witnesses from step 2 therefore occupy different arcs and fix both signs up to exchange.

Return the symmetric contract for unit c,d off {a,b}, D(c)D(d)<0 iff (c∈Sα and d∈Sβ) or (c∈Sβ and d∈Sα). No orientation choice is needed. The side-change child can consume it after identifying open arcs with the corresponding hulls on the punctured boundary. That identification needs the crosscut interior in the open disk and the hull intersection equality. The parent still needs the geometric side-change argument and transport from arbitrary existential representatives to the given ends via equality of unordered roots. These are outside this preparation. No compiler verification was attempted.

## SHA-256 inputs
    75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
    6e62e0e45bab6c5cc5301d1fdfc00ba419f53205ce6d59c22c2cba3153d20cb8  blueprint/nodes/GE-S4-linked.md
    7a279151ee6c768477eaf1d9c08115f90d469097ea503b34a4798098bb1da9ab  blueprint/nodes/GE-S4-diverge.md
    7ba6b64c06407a74475dc369c609ccc077c927b24dbce1d89e6e981f4e9569de  blueprint/nodes/GE-S4-min.md
    a6ad5fececb962b10d8381a524ce2897b00e6bc83609e1dc5dd2249c4098f6a1  blueprint/nodes/GE-D1-base.md
    de19b6199dc60ff9cb5234c9de524de77cb947fcc17ed59d66f385ba9b1db942  blueprint/nodes/GE-D1-flow.md
    24d0e25f8d5deed46ed51c93334d0b80e372611f56a7a19ea1ca5771603254ec  blueprint/nodes/GE-D1-metric.md
    8225ad16e2f2ab160e2e0983ce228a38d30fe1fb2d2f8d928dc4e64c2f1d6874  blueprint/nodes/GE-D1-region.md
    c0014a555050f56cb4ef528e0ddc2ae1f2e19a0c93feb2d86ac7638b25c48ab0  blueprint/nodes/GE-D1-reverse.md
    a17018a6074696308758fb54ecb04e509f6bcc2275290a917fdd44d83736632d  blueprint/nodes/GE-D1-sphere.md
    f2c71b5e0f853a2d5f204122c6e60665fc40ae3171dde708d36eac7a1809b13a  blueprint/nodes/GE-D4-current.md
    d4a505c1a5d89a3849fe262329134d5321084b73a5753d82dca0062621ea918d  blueprint/nodes/GE-D4-intersection.md
    d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
    c55a75b36a52ef9f7ce305e6293dc269a1cc36e88cd13cddb6e035de2f2fe831  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
    7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean
    0a791a2bf16031dd17e798efd1ab763b070bb66850e750de9733e9f544bdbb10  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IntersectionFundamentalDomain.lean
