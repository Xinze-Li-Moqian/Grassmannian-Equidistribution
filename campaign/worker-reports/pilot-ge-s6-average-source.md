# GE-S6-average v1 source preparation

Codex / gpt-6.3-astra / low, worker_routine, prepare. Task task_0ab1fe1b9084, dispatch ctx_ee04cd446eaf. Workspace 66dfba71d7fc448ca6bdd486a57ffb6275e805a7. Author preparation only.

## Source and caller route

1. In paper/sections/06-conclusion.tex:25–34 fix the metric on the residual subset of O and the single sequence supplied by GE-T1.4 (01-introduction.tex:163–170). For each continuous real test φ on S_gM use ℓ j = ℓ_g(γ_{j+1}), a j = η_{γ_{j+1}}(φ), L = ∫φ dm_g. Individual weak convergence supplies ha. The caller supplies hpos from nonconstancy and hdiv through GE-S6-sum using the fixed metric's uniform positive length bound (06:27–29). Pointwise positivity alone does not imply divergence.
2. The referenced measure average is in 03-conjugate-points.tex:347–353. Evaluated on φ its numerator is Σ_{k=1}^N ℓ_g(γ_k) η_{γ_k}(φ), denominator Σ_{k=1}^N ℓ_g(γ_k). Set k=j+1 and N=n+1. Both sums now use j=0,…,n. Every positive N occurs, including N=1. The denominator contains ℓ 0 and all terms are positive. The separate divergence hypothesis counts n terms (j<n), allowing an empty sum at n=0. The denominator is that partial sum at n+1.
3. GE-S6-O can directly take φ=H∘q for q(x,v)=(x,[v]). By 01-introduction.tex:154–161 the weighted value is ν_γ(φ), with both signs yielding the same test value. Thus each term is exactly ∫₀^{ℓ_g(γ)} H(γ(s),[γ̇(s)]) ds, without an extra length or factor of two. The limit is ∫H dΛ_g by 01:16–18. This recovers 01:30–42 for the same sequence for all H. Projection and reversal belong to the caller.

## Scalar contract

No child input. Proposed GrassmannianYangyang.weightedLimit and existing GrassmannianEquidistribution.tendsto_weighted_averages (formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27–32 at 836d63c) share this signature with range qualified and natural indices explicit.

    {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j : ℕ, 0 < ℓ j)
    (hdiv : Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n : ℕ ↦ (∑ j ∈ Finset.range (n + 1), ℓ j * a j) /
      (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop (𝓝 L)

No source blocker. The import across projects is unverified. The frozen declaration and fingerprint were absent from the brief, so post-freeze correspondence and acceptance remain pending. No compilation or independent review performed.

## SHA-256 inputs
87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d  paper/sections/01-introduction.tex
01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
6d15870df7823b3992a10bf14ea9d0014c85609a8adfb086c1cf26640739f73c  formalization_Yangyang/formalization.json
ba82e2b19afad4650a804a34b2a15e69e48f1ed9b7bf2382e93f1ad8e2afc5e8  formalization_Yangyang/blueprint/nodes/GE-S6-average.md
46032b1180c809fe9447f961d6cd9183b7d1a3fd8399fa0b0d66beefdd092649  formalization_Yangyang/blueprint/nodes/GE-S6-O.md
1bff632d476f92f2d0df0b5d7bbc58b4d5f3830bb6b4b254928660d947852fbf  formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean
