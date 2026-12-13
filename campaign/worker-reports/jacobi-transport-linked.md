# Linked Jacobi cotangent transport

The Jacobi lead used Codex gpt-6.2-sol high in the shared checkout on
`formalize-thm11`. The GE-S2-covector proof worker used Codex
gpt-6.3-astra medium in Task `task_6af4fdf9001e`, Dispatch
`ctx_2bbd1a3d160b`. The worker's original report is
`campaign/worker-reports/jacobi-covector-proof.md`.

## Source and linkage

- GE-S2-covector formalizes the fixed-chart derivative of the actual
  transported covector and the vertical scalar equation from the paper
  §2 lines 78–87 and Overleaf §2 lines 120–129. The proof uses joint
  smoothness of the chart flow, the mixed-partial variational equation,
  the accepted frame's overlap and bracket identities, and propagation
  of annihilation of the geodesic generator. The frozen
  `GrassmannianYangyang.covectorTransport` links to
  `GrassmannianYangyang.Provider.covectorTransport` in the worker candidate
  `3919afe17343d8fd962e5e6f04f35aeb1669ebb7`.
- GE-L2.5 uses that frozen child for arbitrary covectors and proves the
  local first-integral clause by differentiating the signed-time flow germ
  from the endpoint. This supplies Overleaf §2 lines 131–135 and paper §3
  lines 52–58. In candidate `7858741e1d480453c5800a581523a5e03cbf3725`, the
  lead registers the covector provider and links the frozen
  `GrassmannianYangyang.jacobiCotangentTransport` to
  `GrassmannianYangyang.Provider.jacobiCotangentTransport`. Both candidates
  were verified with `campaign_ops.py receipt-hashes`.

The child and parent have no external proof conditions. Both statements
retain their registered frozen types. No additional blueprint edges or
upstream builds were needed for linkage.

## Checks

All four project-local modules, the Provider and Frozen Paper modules
named CovectorTransport and JacobiCotangentTransport, compiled with
`lake env lean -o .lake/build/lib/lean/<module>.olean <module>.lean`.
The logs are under `formalization_Yangyang/.lake/logs/jacobi/` with the
prefix `linked-`.

- `check_blueprint.py --root ../blueprint --no-build --lean GE-S2-covector GE-L2.5 --json`
  from the formalization_Yangyang project directory exited 0. The checker reported
  `OK   GE-S2-covector: proved` and `OK   GE-L2.5: proved`.
  Both have empty conditional lists. The check retains the existing
  campaign-wide historical constitutional reviewer warnings.
- `quality_report.py --json --linters --lake-dir formalization_Yangyang`
  on the four absolute module paths exited 0 with zero failing files
  in `linked-transport-quality.json`.
- The worker report and its quality JSON also passed name checks.
  `OK check-names: 2 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`.
- This report and the linked quality JSON passed name checks.
  `OK check-names: 2 file(s), 4 distinct name(s), 4 found in sources, 0 by Lean probe, 0 unresolved`.

Canonical promotion was requested for the covector child and then its
Jacobi transport parent. The scoped acceptance manifest follows once
both statuses are formalized.
