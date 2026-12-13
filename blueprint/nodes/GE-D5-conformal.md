---
id: GE-D5-conformal
kind: definition
status: scaffold
source: "§5 sec:selection (overleaf/sections/05-selection.tex:1) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-109"
package: geodesics
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D5-conformal: Smooth conformal family

## Statement

For finitely many smooth real tests fᵢ set g_t = exp(2Σ tᵢ fᵢ)g. The exponent for length is half the metric exponent.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.conformal` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:30` at `836d63c`.

## Open issues



## Review log
