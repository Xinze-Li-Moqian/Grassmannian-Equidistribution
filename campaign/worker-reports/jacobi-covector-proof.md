# GE-S2-covector v1

Codex gpt-6.3-astra medium, worker_hard, proof stage, in the shared
Grassmannian-Equidistribution checkout on formalize-thm11.
Task task_6af4fdf9001e, dispatch ctx_2bbd1a3d160b, parent GE-L2.5.

## Provider and linkage

In formalization_Yangyang/GrassmannianYangyang, the new
Provider/Paper/CovectorTransport.lean proves
`GrassmannianYangyang.Provider.covectorTransport`. The corresponding
Frozen/Paper/CovectorTransport.lean imports the provider and uses it as
the proof of `GrassmannianYangyang.covectorTransport`, preserving its type.
The parent and graph were untouched.

The private variation lemmas adapt Dynamics/Flow/Variation to a germ of
the actual flow. In a fixed angular chart the orbit equation and symmetry
of the second derivative give the forward variation. Differentiating the
left inverse identity gives the inverse variation because the forward
derivative is surjective by finite dimensionality. Evaluation gives the
bracket formula for every differentiable local representative, applied
here to each smooth test field and the two frame fields.

The GE-S2-frame overlap identities identify both pairings near each time.
The vertical and horizontal bracket identities give the two derivatives.
Joint smoothness of the reverse chart flow gives C² regularity directly
by differentiating in space and composing with the smooth orbit.
Differentiating the flow group law transports the generator. If the
characteristic covector also kills the other two frame elements, spanning
and the inverse identity force the original covector to vanish.

No new blueprint step or edge is required. The proof uses the existing
JointAction and Tau Ceti artifacts without building upstream modules.

## Verification and handoff

The code commit is `3919afe17343d8fd962e5e6f04f35aeb1669ebb7`, from
`campaign_ops.py receipt-hashes --commit 3919afe17343d8fd962e5e6f04f35aeb1669ebb7`
with the provider and frozen paths above, relative to the repository root.

From formalization_Yangyang, the following checks logged under .lake/logs/jacobi.

- `lake env lean -o .lake/build/lib/lean/<module>.olean <module>.lean` on each
  module exited 0 at default limits. Logs covector.log and covector-frozen.log
  are empty.
- `quality_report.py --lake-dir formalization_Yangyang <absolute provider> <absolute frozen> --json --linters`
  exited 0 with zero failing files in covector-quality.json.
- `check_blueprint.py --root ../blueprint --no-build --lean GE-S2-covector`
  exited 1 in covector-blueprint.log because the canonical node has no
  provider registration and thus rejects the provider import and proof body.
- Repeating with `--root .lake/logs/jacobi/covector-blueprint` exited 0
  with `OK   GE-S2-covector: proved` in covector-overlay.log. This is a
  scratch copy of the blueprint, changing only the following metadata on
  GE-S2-covector. The lead should request canonical registration and recheck.

```yaml
provider_target: GrassmannianYangyang.Provider.covectorTransport
provider_module: GrassmannianYangyang.Provider.Paper.CovectorTransport
layer: paper
```

The same scratch `check_blueprint.py --lean GE-S2-covector` check with
`--json` exited 0. In covector-proof.json the recorded and native
fingerprints both read `n1:000000000676142e`. The Lean state is proved,
with empty problem and axiom lists and no open proof condition.
