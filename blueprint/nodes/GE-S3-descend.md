---
id: GE-S3-descend
kind: step
status: formalized
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:324-329"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D2-index, GE-D2-KS, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-P3.4, GE-L2.2, GE-D1-area, GE-D1-base, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.descendUniqueness
lean_module: GrassmannianYangyang.Frozen.Paper.DescendUniqueness
provider_target: GrassmannianYangyang.Provider.descendUniqueness
provider_module: GrassmannianYangyang.Provider.Paper.DescendUniqueness
layer: paper
lean_fingerprint: n1:00000000d2882bf1
---

# GE-S3-descend: Analytic rigidity descends

## Statement

For a metric analytic on the chosen model with the marked property upstairs, push the unique lifted admissible probability back to obtain uniqueness downstairs.

If the induced analytic metric has a hyperbolic orbit with a negative test and a transverse homoclinic point off it, then P_g={m_g}.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-cover](GE-D2-cover.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Unpack the marked data in the orientable or nonorientable alternative and apply the oriented analytic proposition to the corresponding metric. In the cover case descend using the exact probability lift of Lemma 2.2.

### Step 1: The oriented base alternative uses the mark directly

Justification: Orientability yields an orientation indexed by `Fin 2` by taking a basis of the real two-dimensional model and expressing the orientation with that index set. The given analytic metric, marked orbit, common smooth compactly supported test and bundled hyperbolic-return, negative-index, and transverse-homoclinic witnesses are exactly the inputs of [GE-P3.4](GE-P3.4.md). Its output is the desired base equality.

### Step 2: The nonorientable alternative gives analytic uniqueness on the prescribed cover

Justification: The orientation double cover of the connected nonorientable base is connected and has its canonical orientation. Its atlas is lifted from the base analytic atlas, and the prescribed metric is the pullback by the analytic local diffeomorphism of the cover. Thus its analyticity follows from the base assumption by the analytic metric pullback identity. Use that cover's marked orbit and the same smooth compact test supplied by the hypothesis in [GE-P3.4](GE-P3.4.md), with the cover data and the cover's canonical orientation, obtaining $\mathcal P_{\widehat g}=\{m_{\widehat g}\}$.

### Step 3: The probability lift yields exact downstairs equality

Justification: The last conjunct of [GE-L2.2](GE-L2.2.md), at the original metric $g$, is the implication from the equality proved in Step 2 to the requested equality. Its cover metric is definitionally the prescribed pullback used in Step 2. The implication lifts every base competitor admissibly, identifies its lift with the unique cover Liouville measure, and pushes it down to $m_g$. The same lemma pushes admissible cover Liouville measure down into the base fibre, giving the reverse singleton inclusion.

## Lean correspondence

Port the two case branches of `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Analytic.lean:53–70`. The current frozen analytic proposition takes the explicit compact test and covers the oriented applications; its registered analytic inputs therefore remain behind that proposition. Use `SmoothMetric.IsAnalytic.lift` for the prescribed pullback.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-14 | reviewer: ctx_d3fdfda536e7 | scope: acceptance | verdict: pass | campaign/reviews/lead2-descend-acceptance-v1.md
