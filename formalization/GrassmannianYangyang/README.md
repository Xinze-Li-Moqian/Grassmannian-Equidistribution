# Yangyang Li's paper proofs

Run the commands in the [shared Lean project](../README.md) from `formalization/`.
The target `lake build GrassmannianYangyang` builds the four statements below
and their transitive imports. The proofs still depend on literature assumptions.

| Result in the blueprint | Statement | Proof |
| --- | --- | --- |
| [1.1 · Equidistribution](../../blueprint/nodes/GE-T1.1.md) | [Theorem11](Frozen/Paper/Theorem11.lean) | [Theorem11](Provider/Paper/Theorem11.lean) |
| [1.2 · Smooth closing](../../blueprint/nodes/GE-C1.2.md) | [Corollary12](Frozen/Paper/Corollary12.lean) | [Corollary12](Provider/Paper/Corollary12.lean) |
| [1.3 · Metrics with conjugate points](../../blueprint/nodes/GE-T1.3.md) | [Theorem13](Frozen/Paper/Theorem13.lean) | [Theorem13](Provider/Paper/Theorem13.lean) |
| [1.4 · Interior without conjugate points](../../blueprint/nodes/GE-T1.4.md) | [Theorem14](Frozen/Paper/Theorem14.lean) | [Theorem14](Provider/Paper/Theorem14.lean) |

[Frozen](Frozen/) defines the public statements. A statement backed by a
proof calls the matching declaration in [Provider](Provider/). [Library](Library/)
contains supporting results. [Drafts](Drafts/INDEX.md) preserves exploratory
statements outside the build. Other branches of the proof may contain open
steps outside the four results above.

For Corollary 1.2, the proof uses Theorem 1.1 to find metrics with dense
periodic directions. It approximates the given vector by periodic vectors,
matches their base points and velocities by small diffeomorphisms, then
pulls the metrics back. Equality in the tangent bundle fixes the original
vector. See the [proof outline](../../blueprint/nodes/GE-C1.2.md).

## Checking compatibility

From `formalization/`, run `lake build GrassmannianEquidistribution ExternalInputs GrassmannianYangyang`
followed by `lake env lean scripts/AuditCombined.lean`. The [joint check](../scripts/AuditCombined.lean)
uses the same exact-vector conclusion for three derivations.

* The campaign supplies [Corollary 1.2](Frozen/Paper/Corollary12.lean) directly.
* Its Theorem 1.1 supplies the equidistribution hypothesis of the strict
  [`corollary12_of_main`](../GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean).
* Its Theorem 1.4 supplies the individual-orbit hypothesis of
  [`ExternalInputs.closing_of_individual`](../ExternalInputs/DensityApplications.lean).

The joint audit follows compiled declarations. At the integrated snapshot,
Theorem 1.1 and Corollary 1.2 each use the same 16 external placeholders.
Theorem 1.3 uses 14 and Theorem 1.4 uses 5. The [original review](../../campaign/reviews/lead1-corollary12-acceptance-v1.md)
counts 17 blueprint dependencies for Corollary 1.2. The additional node,
[`GE-X-swCriterion`](../../blueprint/nodes/GE-X-swCriterion.md), remains in
the blueprint for Lemma 2.9. The compiled proof uses the
[local criterion](Provider/Paper/AnalyticLocal.lean) without importing that stub.

To include supporting modules outside the four results' imports, run the
following from `formalization/` after staging any new modules.

```sh
python3 ../campaign/tools/serial_build.py --roots GrassmannianYangyang --list | xargs lake build
```

## Source history

The integrated snapshot of `formalize-thm11` is
[`41ea9e6a`](https://github.com/Xinze-Li-Moqian/Grassmannian-Equidistribution/tree/41ea9e6a661b0b936004cf8ad1d0494cbf01e0ac).
Its 245 `GrassmannianPorted` modules matched the shared library after
removing the provenance header and restoring import paths. Imports now
use `GrassmannianEquidistribution` directly. The theorem names are unchanged.

The [campaign records](../../campaign/) preserve the original paths, hashes
and review decisions. Use that snapshot to reproduce historical checks,
including the original migration tools. For the current build use
[`formalization.json`](../../formalization.json) and the shared project commands.
