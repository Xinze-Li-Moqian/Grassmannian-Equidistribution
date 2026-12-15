# Smooth support inclusion

**Status.** Verified in Lean for arbitrary smooth metrics on the original class of compact connected surfaces, including nonorientable surfaces. The statement of `Grassmannian.Surfaces.supportInclusion` is unchanged. The proof uses no analytic regularity of the metric or of the Fourier completion. Separate compilation of the revised modules under `lake env lean` and an importing axiom check gave

```text
'Grassmannian.Surfaces.supportInclusion' depends on axioms: [propext, Classical.choice, Quot.sound]
'Grassmannian.Surfaces.Transport.oriented' depends on axioms: [propext, Classical.choice, Quot.sound]
```

These are local checks. The clean build, independent kernel replay, integration into the four targets and whole-project counts are reported separately.

## Mathematical changes

* `ScalarConjugate.lean` converts conjugacy via a negative test to a normalized scalar solution with a later zero. It uses the existing Morse index theorem and scalar nonnegativity on an interval free of zeros. The present Lean proof retains that bridge to the original intrinsic definition.
* `WeakGap.lean` proves strict positivity on any nonnegative, nonzero test supported away from the measure. It uses the real cosine coefficients of the smooth angular response to the test and a finite Fejér inequality. The proof internally gives half the Liouville mass as a lower bound. The public lemma states the strict sign needed for support. No conditional densities, boundary values of the cotangent kernel or orbit restrictions enter this argument.
* The weak flow-invariance theorem in `Lemma_4_1/FlowInvariance.lean` now uses smooth angular charts and the existing `SmoothTest.flowDerivative`. The file still contains unrelated analytic material. Its analytic theorems are unnecessary for this step.
* `JacobiProbe.lean` recovers the transported angular derivative of a smooth test from the existing cotangent transport theorem by the chain rule. It has initial data $Vf,-Hf$. The coordinate construction in `Dynamics/Flow/TransverseFrame.lean` now retains the images of all three basis vectors. This gives dual covectors with arbitrary values on $V,H$, realized by multiplying a linear coordinate function vanishing at the center by a smooth cutoff equal to one there.
* `TransportPositivity.lean` chooses two probes reproducing the normalized scalar fundamental solutions at the given initial point. At every other point the three sampled values of **any** test belong to a space of dimension at most two. Signed two-by-two minors of the pair of probes thus annihilate the three samples of every test. At the chosen point the minors equal $A_-B_+-B_-A_+$, $-B_+$ and $B_-$. These data are smooth in the initial point because the probes and the three fixed flow maps are smooth. This dispenses with parameter-dependent smoothness of a fundamental matrix. Where the probes lose rank, the determinant identity still holds. Positivity is needed only near the chosen point.
* `WeakTransport.lean` works entirely on smooth tests. For weights $b_t=c_t\psi$, put $D=\sum_t Y_t b_t$. Then $\sum_t Y_t(b_tD)=D^2$ by the vector-field relation. Each summand integrates to zero by flow invariance of Liouville measure and periodicity of the angular derivative. Its full support implies $D=0$ everywhere. This accounts for derivatives of the weights in the transpose and avoids a distribution-valued ODE. Flow invariance gives $\langle h,Y_t b_t\rangle=\langle h,V(b_t\circ\varphi_{-t})\rangle$. Each term is strictly positive since the transported test is nonzero, nonnegative and still supported in the complement. Their sum vanishes, a contradiction.
* `Proof.lean` reuses the orientation-cover argument with `Transport.oriented`. The old analytic-metric proof is unnecessary. The proof of the smooth result itself now excludes `externalSingularSupport` unconditionally. Whether the same input was already bypassed in a previous target closure is a separate graph question.

## Scope and costs

Relative to `0980bccf`, the former `Lemma_3_1` directory contained 2,330 lines. Its seven retained or replacement files total 1,132 lines (including the unchanged 137-line orientation-cover proof). Counted by physical lines, the reduction here is 1,198 lines before shared modules and any deletions elsewhere. The two shared modules `TransverseFrame` and `FlowInvariance` have no net change in line count together. These local counts do not measure reachable proof expressions. The alternative is attractive primarily because it proves the unrestricted smooth result with the standard logical axioms.

`A.tex` gives a replacement for the oriented part of Lemma 3.1. It uses the manuscript's existing smooth three-time identity, while the Lean version constructs the coefficients by minors. The new positivity argument uses only Fourier series of a scalar smooth function. Divergence in the displayed proof is the usual product rule for smooth vector fields.

**Typesetting check.** In a disposable copy of the current main-workspace manuscript, substituting `A.tex` for the oriented part of the support proof and retaining the nonorientable paragraph gave a successful `latexmk -pdf` build of 27 pages. The final log reported no undefined references, warnings or overfull boxes. No Overleaf files were changed.

A search in the current manuscript found all cross-references to `lem:herglotz` and `eq:herglotz` in the replaced paragraph. Adoption of this proof would make the radial formula optional, subject to retaining the historical attribution in Section 2.
