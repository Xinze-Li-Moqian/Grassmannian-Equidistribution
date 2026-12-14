---
id: GE-S4-local
kind: step
status: audited
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:202-204"
package: currents
statement_inputs: [GE-D4-push, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-D1-base]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.localLiftConvergence
lean_module: GrassmannianYangyang.Frozen.Paper.LocalLiftConvergence
provider_target: GrassmannianYangyang.Provider.localLiftConvergence
provider_module: GrassmannianYangyang.Provider.Paper.LocalLiftConvergence
layer: paper
lean_fingerprint: n1:00000000262d7183
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-local: Weak convergence after local lifting

## Statement

A finite covering-chart partition on each compact support reduces convergence of local lifts on compact tests to weak convergence downstairs. Uniform bounds there permit uniformly converging integrands.

For radially identified finite measures ν_j ⇀ ν on the unit bundle the full local lifts converge on every compactly supported continuous test upstairs.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Transport each local lift into the same incidence bundle. Split a fixed compactly supported test into sheetwise tests downstairs. Uniform compact mass bounds then allow varying tests. This expands paper/sections/04-currents.tex:202–204.

### Step 1: Transport the sheet identities to the reference sphere

Justification: The radial homeomorphism preserves the base point. Pushing a local lift forward on the sphere coordinate therefore preserves its almost-everywhere incidence identity. On an open injective sheet, restriction by the disk coordinate commutes with this pushforward. Under projection to the reference sphere, the frozen sheet identity becomes exactly the weakly converging downstairs pushforward restricted by the same footpoint condition. The limit lift already satisfies this reference-sheet identity. Thus all the measures to be tested use one common covering and one reference sphere.

### Step 2: Descend fixed compactly supported tests on finitely many sheets

Justification: Project a compact support into the disk. Cover that compact set by finitely many open injective sheets and choose continuous cutoff functions with compact supports inside the respective sheets, summing to one on the projected support. Such cutoffs are obtained by shrinking to relatively compact sheet neighborhoods and taking a partition of unity on that compact set. Multiplying the test by the pulled-back cutoff in the disk variable gives a finite sum of compactly supported continuous tests, each supported inside a single sheet.

For each piece on a sheet $V$, define its test downstairs on the footpoint preimage of $p(V)$ by using the continuous inverse of $p|_V$ for the disk coordinate. Extend by zero to the rest of the reference sphere. The support in the disk is a compact subset of $V$, so its projected image is closed in the compact Hausdorff base and is contained in $p(V)$. Near each point outside $p(V)$ the extended test is zero. Hence the extension is continuous, and it is bounded on the compact reference sphere. Incidence and the sheet identity from Step 1 identify its integral downstairs with the integral of the original piece against the reference lift. Weak convergence downstairs applies to each piece and finite summation gives the first conclusion.

### Step 3: Bound the lifted masses uniformly on each compact set

Justification: Cover the disk projection of a fixed compact set $K$ by finitely many open injective sheets. Each lifted mass on a sheet is the corresponding finite downstairs mass over its image and is bounded by the entire downstairs mass. Weak convergence with the constant test one gives convergence of the downstairs total masses, so they and the limit mass have one finite bound. Multiplying by the number of sheets gives a single finite bound for the lifts on $K$. Choose its nonnegative real value for the bound in the frozen statement.

### Step 4: Pass from fixed to uniformly varying tests

Justification: Continuity and the common compact support give integrability for each test against the corresponding measure using Step 3. The absolute integral of the difference of the varying test and the fixed limit test is at most the uniform difference on $K$ times the common mass bound there. It tends to zero. The integral of the fixed limit test converges by Step 2, so adding the vanishing difference proves the final conclusion.

## Lean correspondence

The candidate uses the local-lift projection of the endpoint graph, then transports the lifted measures by the radial identification on the sphere coordinate. The three conclusions give convergence on fixed compactly supported tests, uniform bounds on each compact set, and convergence of uniformly varying tests on a common compact support.

The provider uses incidence and the sheet pushforward identities to turn each compactly supported piece into a continuous test downstairs. The same finite sheet cover bounds the lift masses, and the estimate for the integral of the difference yields the varying-test conclusion.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_ce0f7e7033b1 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-local-lift-acceptance.md
