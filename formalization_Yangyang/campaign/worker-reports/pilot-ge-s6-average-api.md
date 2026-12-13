# GE-S6-average · pinned API preparation

Codex / gpt-6.3-astra / low · worker_routine · prepare · task_a1faadfcfc97 / ctx_75770efb1599. Static author preparation only. Paths relative to formalization_Yangyang.

## Source and contract

../paper/sections/06-conclusion.tex:26–34 separates divergence from the finite-prefix and tail argument for each continuous test. In blueprint/nodes/GE-S6-O.md the consumer obtains individual convergence from GE-T1.4 and divergence from GE-S6-sum, then uses GE-S6-average with positive lengths and the scalar test values. No additional child or project proof input is needed for the scalar limit.

## Declaration and route

../formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27–32 declares GrassmannianEquidistribution.tendsto_weighted_averages with the following signature (opens at lines 16–17).

    theorem tendsto_weighted_averages {ℓ a : ℕ → ℝ} {L : ℝ}
        (hpos : ∀ j, 0 < ℓ j)
        (hdiv : Tendsto (fun n ↦ ∑ j ∈ range n, ℓ j) atTop atTop)
        (ha : Tendsto a atTop (𝓝 L)) :
        Tendsto (fun n ↦ (∑ j ∈ range (n + 1), ℓ j * a j) /
          (∑ j ∈ range (n + 1), ℓ j)) atTop (𝓝 L)

After freeze, compare the actual provider type with v1, import GrassmannianEquidistribution.Paper.Section06.WeightedAverages.Proof directly and reference the qualified theorem with positivity, divergence and convergence in that order. The inferred Nat binders and Finset.range qualification are the only apparent presentation differences. No index conversion or uniform lower bound is needed. Retain Filter and scoped Topology for the candidate syntax.

Lines 1–19 expose the theorem in a public section. Paper.Equidistribution and TauCeti.Dynamics.Flow.PeriodBound are public imports, Mathlib.Analysis.Asymptotics.SpecificAsymptotics is a private implementation import. Section01/Theorem_1_1/Proof.lean:6 publicly reexports the defining module. Lines 33–43 use little-o summation, successor shift and positivity for cancellation. The measure-space variables start later at line 45. No visible placeholder or custom axiom in the body. ../formalization/Checks.lean:1869 requests an axiom print but supplies no result. Pending freeze and authorized provider check, verify direct import elaboration and transitive axiom closure of both declarations, including exclusion of frozen stub dependencies. No compiler run or independent review here.

## Versions and SHA-256

HEAD 66dfba71d7fc448ca6bdd486a57ffb6275e805a7. The defining file has no diff against the node citation 836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8. lakefile.toml:7–9 and lake-manifest.json:4–31 resolve the strict package by local path ../formalization, so that citation is not a Lake revision lock. Both lean-toolchain files specify leanprover/lean4:v4.37.0-rc2. Inherited TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 and mathlib a7bad5ae42e320dcf36ebf887120108d5239c727.

- GE-S6-average.md (also matches main working node) ba82e2b19afad4650a804a34b2a15e69e48f1ed9b7bf2382e93f1ad8e2afc5e8
- WeightedAverages/Proof.lean 1bff632d476f92f2d0df0b5d7bbc58b4d5f3830bb6b4b254928660d947852fbf
- 06-conclusion.tex 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75
- formalization.json 6d15870df7823b3992a10bf14ea9d0014c85609a8adfb086c1cf26640739f73c
- lake-manifest.json fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44
