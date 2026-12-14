# GE-L2.4 linked proof

Jacobi lead, Codex gpt-6.2-sol high, in the main checkout on
`formalize-thm11`. The candidate is commit
`12b3d398cc2f49aff1e232bab9d3b770bef926ef`. The three changed paths are
`blueprint/nodes/GE-L2.4.md` and
`formalization_Yangyang/GrassmannianYangyang/{Provider,Frozen}/Paper/PositiveJacobiSolutions.lean`.

`GrassmannianYangyang.Provider.positiveJacobiSolutions` obtains the weighted
square identity from the frozen GE-S2-square and uses the frozen GE-S2-segment
criterion to produce a negative test from conjugacy. The square identity
gives nonnegative index for that same test and rules it out. This is the
argument in Overleaf §2 lines 100–109 and paper §2 lines 62–71. Positivity
makes the division by the solution well-defined at every time.
`GrassmannianYangyang.positiveJacobiSolutions` links directly to the provider
with its reviewed signature unchanged. The proof is conditional exactly on
GE-X-morseIndex through the segment criterion.

## Checks

From `formalization_Yangyang/`, both commands exited 0.

```sh
lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.olean GrassmannianYangyang/Provider/Paper/PositiveJacobiSolutions.lean
lake env lean -o .lake/build/lib/lean/GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.olean GrassmannianYangyang/Frozen/Paper/PositiveJacobiSolutions.lean
```

Logs under `formalization_Yangyang/.lake/logs/jacobi/`:
`positive-jacobi-provider.log` and `positive-jacobi-linked.log`.
The blueprint checker with `--root ../blueprint --no-build --lean GE-L2.4`
exited 0, and `positive-jacobi-linked-blueprint.log` records
`OK   GE-L2.4: proved, conditional on external stub(s) GE-X-morseIndex`.
Its total-division warning is the statement-review note already addressed
by positivity. The current campaign configuration also emits two historical
constitutional-launch warnings unrelated to this node.
`quality_report.py --json --linters --lake-dir formalization_Yangyang`
on the absolute paths of both Lean files exited 0.
`positive-jacobi-linked-quality.json` records no findings for either module.
The report and quality JSON name check finished with
`OK check-names: 2 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`.

Request canonical formalized promotion. GE-L2.3 can join the next scoped
integration once the coordinator registers its pending reversal edge and its
proof is linked.
