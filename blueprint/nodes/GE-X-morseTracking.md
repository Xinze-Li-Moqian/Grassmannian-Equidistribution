---
id: GE-X-morseTracking
kind: theorem
status: statement-frozen
source: "paper/references.tex Morse · Gouëzel–Shchur arXiv 1810.04579 dated 28 September 2018 Thm. 1.1 pp. 1–2"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalMorseTracking
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking
lean_fingerprint: n1:000000001f8b6c83
---

# GE-X-morseTracking: Quantitative Morse lemma

## Statement

[Theorem 1.1](https://arxiv.org/pdf/1810.04579#page=1). “Consider a $(\lambda,C)$-quasi-geodesic $Q$ in a $\delta$-hyperbolic space $X$, and $G$ a geodesic segment between its endpoints. Then the Hausdorff distance $\mathrm{HD}(Q,G)$ between $Q$ and $G$ satisfies $\mathrm{HD}(Q,G)\le92\lambda^2(C+\delta)$.”

For every metric space (X,d), δ≥0 satisfying (x,z)w≥min((x,y)w,(y,z)w)−δ for all x,y,z,w∈X, real a≤b, λ≥1, C≥0 and map f:[a,b]→X with |s−t|/λ−C≤d(f(s),f(t))≤λ|s−t|+C for all s,t, every geodesic segment G from f(a) to f(b) satisfies d_H(f([a,b]),G)≤92λ²(C+δ).

## Conventions

Gouëzel–Shchur, Theorem 1.1 p. 1 and conventions pp. 1–2. The Gromov product is (x,y)w=(d(x,w)+d(y,w)−d(x,y))/2. A geodesic segment is the image of an isometric compact real interval. Use the maximum of the two suprema of distances to the other set. No continuity assumption on f or general existence of segments in X is needed.

**Project application outside the stub.** Apply in the auxiliary hyperbolic plane with C=0 after proving the comparison bound. The compact segment assertion alone is cited. GE-S4-track must derive the two-sided bounds on rays and lines by exhaustion.

Checked PDF SHA-256 `fa8de4ca01ade563a350edb665f8f2c5edc6b34509593eb9326dd163f5428e35`.

## Proof

Outline. This is a cited result with no proof in the campaign yet.

## Lean correspondence

New external obligation. No unconditional project declaration has been identified for the full statement.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log

- 2026-12-13 | reviewer: ctx_5a844ccc4a16 | scope: statement | verdict: pass | campaign/reviews/geodesics-tracking-statement-v1.md
