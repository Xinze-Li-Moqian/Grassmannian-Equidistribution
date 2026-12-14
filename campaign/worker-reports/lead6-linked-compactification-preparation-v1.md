# GE-S4-linked v1 · Step 2 compactification

Author preparation only, codex / gpt-6.3-astra / medium, worker_hard pool 0. Lead 6 task_0ea9d6c105ee / ctx_e7f43c5d0ffd assigned task_9856be7ebcdb / ctx_d89f67bd7865, session 653947c1-5b22-4c33-b24d-14c7852dd4d5. Brief HEAD 070bd800e5ba, observed checkout 7b9538c40bbc. The linked node hash still matches. No Lean edits, compiler experiments, independent review or proof claim.

## Contract for a local helper

Paper §4, paper/sections/04-currents.tex:91–102, especially 99–100 (“Each line extends to a simple arc in the closed disk”). The actual frozen declaration is present under formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean:23–58, fingerprint n1:000000009235c8d9. Its limits are in ℂ.

Write D = Metric.ball (0 : ℂ) 1, I = unitInterval and f(t) = (c t).val. Proposed input is c : C(ℝ, D), Function.Injective c, a b : ℂ, ‖a‖ = 1, ‖b‖ = 1, a ≠ b, Tendsto f atBot (𝓝 a), Tendsto f atTop (𝓝 b). Return ∃ γ : Path a b, γ.IsCrosscut D ∧ γ '' Set.Ioo (0 : I) 1 = Set.range f. The parent supplies injectivity from Step 1 via GE-S4-min and the three endpoint facts from the coefficient/root identification in Step 2. Limits alone do not imply those facts. Use twice in Step 3. GE-S4-diverge only concerns comparing two meeting lines and is unnecessary for this helper.

## Route and pinned declarations

All Mathlib locations below are relative to Mathlib/ at a7bad5ae42e320dcf36ebf887120108d5239c727. TauCeti is c7c4564a2d2b8569c6b0b754ab2de02515355909. Both checkout revisions agree with formalization_Yangyang/lake-manifest.json:16,26. Lean v4.37.0-rc2. Import the corresponding modules explicitly where missing.

1. Use EReal as the parameter before converting to I. Pseudocode for F : EReal → ℂ is bottom ↦ a, finite t ↦ f(t), top ↦ b. Data/EReal/Basic.lean:119–137 gives EReal.rec {motive : EReal → Sort*} (bot : motive ⊥) (coe : ∀ a : ℝ, motive a) (top : motive ⊤) : ∀ a : EReal, motive a. Specify the constant motive ℂ. The three evaluation rules EReal.rec_bot, rec_coe, rec_top are definitional.

2. Check continuity pointwise using exactly the following filter identities. Topology/Instances/EReal/Lemmas.lean:58,140,153 gives EReal.nhds_coe {r : ℝ} : 𝓝 (r : EReal) = (𝓝 r).map (↑), EReal.nhdsWithin_bot : 𝓝[≠] (⊥ : EReal) = (atBot).map Real.toEReal and EReal.nhdsWithin_top : 𝓝[≠] (⊤ : EReal) = (atTop).map Real.toEReal. At either end first use continuousAt_iff_punctured_nhds : ContinuousAt F x ↔ Tendsto F (𝓝[≠] x) (𝓝 (F x)) (Topology/NhdsWithin.lean:305). At finite points use full neighborhoods. In all three cases Filter.tendsto_map'_iff : Tendsto F (Filter.map g l) m ↔ Tendsto (F ∘ g) l m (Order/Filter/Tendsto.lean:149) with g = Real.toEReal reduces the goal to the given left limit, continuity of f from continuous_subtype_val composed with c.continuous, or the given right limit. Full endpoint neighborhoods would incorrectly include the endpoint itself in a map from ℝ.

3. Check injectivity on EReal by the same three parameter cases on both sides. Finite values use Subtype.val_injective and injectivity of c. Mixed cases use ‖f(t)‖ < 1 from (c t).property, Metric.mem_ball and dist_zero_right. Two different ends use a ≠ b. This avoids case splits on interval inequalities.

4. Pseudocode for e : I ≃o EReal is ENNReal.orderIsoUnitIntervalBirational.symm followed by ENNReal.logOrderIso, using OrderIso.trans. Basic/ENNReal/Inv.lean:644 gives ENNReal.orderIsoUnitIntervalBirational : ℝ≥0∞ ≃o Icc (0 : ℝ) 1. Analysis/SpecialFunctions/Log/ENNRealLogExp.lean:85 gives ENNReal.logOrderIso : ℝ≥0∞ ≃o EReal. OrderIso.continuous (e : α ≃o β) : Continuous e in Topology/Order/MonotoneContinuity.lean applies to the order topologies. OrderIso.map_bot : e ⊥ = ⊥ and its dual map_top : e ⊤ = ⊤ (Order/Hom/Basic.lean:1396) identify the endpoints. Present I's 0 and 1 as bottom and top if rewriting needs help (Topology/UnitInterval.lean:53). Bundle F ∘ e as γ using Path's C(I, ℂ), source' : toFun 0 = a, target' : toFun 1 = b (Topology/Path.lean:60–64). Injectivity is inherited by composition.

5. Compute the image before constructing the crosscut certificate. Set.image_comp (f : β → γ) (g : α → β) (a : Set α) : (f ∘ g) '' a = f '' (g '' a) (Data/Set/Image.lean:234) and OrderIso.image_Ioo (e : α ≃o β) (a b : α) : e '' Ioo a b = Ioo (e a) (e b) (Order/Interval/Set/OrderIso.lean:60) reduce the image to F '' Ioo ⊥ ⊤. EReal.range_coe_eq_Ioo : range Real.toEReal = Ioo ⊥ ⊤ (Data/EReal/Basic.lean:312) and Set.range_comp (g : α → β) (f : ι → α) : range (g ∘ f) = g '' range f (Data/Set/Image.lean:650), both read backwards, give range f directly. This equality supplies MapsTo since all f values belong to D.

6. TauCeti/Analysis/Complex/Conformal/PrimeEnd/Crosscut/Basic.lean:67–75 defines Path.IsCrosscut (γ : Path x y) (U : Set ℂ) : Prop as Function.Injective γ ∧ x ∈ frontier U ∧ y ∈ frontier U ∧ MapsTo γ (Ioo (0 : I) 1) U. Use frontier_ball (x : E) {r : ℝ} (hr : r ≠ 0) : frontier (ball x r) = sphere x r (Analysis/Normed/Module/RCLike/Real.lean:72), Metric.mem_sphere : y ∈ sphere x ε ↔ dist y x = ε and dist_zero_right for the two remaining fields. Metric.mem_ball and mem_sphere are in Topology/MetricSpace/Pseudo/Defs.lean:398,458.

For the consumer, Path.IsCrosscut.range_inter_eq_image_Ioo (hγ : IsCrosscut γ U) (hU : IsOpen U) : range γ ∩ U = γ '' Ioo (0 : I) 1 (same TauCeti file:146) converts directly to range γ ∩ D = range f. Equivalently range γ minus {a,b} is range f by the three EReal cases and endpoint exclusion. Keep the common codomain ℂ for intersections, recovering disk subtype equality by Subtype.ext.

## Remaining obligation

No missing API identified by source inspection. Elaboration, explicit imports, endpoint coercions and consumer integration remain unchecked. Named wait in retained session for Lead 6 GE-S4-linked Step 2 integration under a fresh gated proof assignment. The parent remains conditional on GE-X-morseTracking per the brief.

## Input SHA-256

    75adad13e2bb7c6b2d12138cea65f233e07472011c461de7722591fcee8bcca3  formalization.json
    d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
    a6ad5fececb962b10d8381a524ce2897b00e6bc83609e1dc5dd2249c4098f6a1  blueprint/nodes/GE-D1-base.md
    de19b6199dc60ff9cb5234c9de524de77cb947fcc17ed59d66f385ba9b1db942  blueprint/nodes/GE-D1-flow.md
    24d0e25f8d5deed46ed51c93334d0b80e372611f56a7a19ea1ca5771603254ec  blueprint/nodes/GE-D1-metric.md
    8225ad16e2f2ab160e2e0983ce228a38d30fe1fb2d2f8d928dc4e64c2f1d6874  blueprint/nodes/GE-D1-region.md
    c0014a555050f56cb4ef528e0ddc2ae1f2e19a0c93feb2d86ac7638b25c48ab0  blueprint/nodes/GE-D1-reverse.md
    a17018a6074696308758fb54ecb04e509f6bcc2275290a917fdd44d83736632d  blueprint/nodes/GE-D1-sphere.md
    f2c71b5e0f853a2d5f204122c6e60665fc40ae3171dde708d36eac7a1809b13a  blueprint/nodes/GE-D4-current.md
    d4a505c1a5d89a3849fe262329134d5321084b73a5753d82dca0062621ea918d  blueprint/nodes/GE-D4-intersection.md
    7a279151ee6c768477eaf1d9c08115f90d469097ea503b34a4798098bb1da9ab  blueprint/nodes/GE-S4-diverge.md
    7ba6b64c06407a74475dc369c609ccc077c927b24dbce1d89e6e981f4e9569de  blueprint/nodes/GE-S4-min.md
    6e62e0e45bab6c5cc5301d1fdfc00ba419f53205ce6d59c22c2cba3153d20cb8  blueprint/nodes/GE-S4-linked.md
    dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
    fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
    c55a75b36a52ef9f7ce305e6293dc269a1cc36e88cd13cddb6e035de2f2fe831  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean
