# A stronger lower bound

Run `python3 structural/sharp/check.py` after the library build. This compiles Sharp.lean as an alternative standalone module and inspects its compiled theorem bodies alongside WeakGap. Both have the same project dependencies. The main root imports only WeakGap. The measured standalone alternative reuses that file's geometric sum, summability and mode calculations and is counted in the whole-repository inventory.

| Module | Lines | Bytes | Theorems | Proof objects | Statement objects |
|---|---:|---:|---:|---:|---:|
| Active WeakGap | 283 | 14,060 | 6 | 30,370 | 3,358 |
| Standalone Sharp | 291 | 14,586 | 7 | 35,166 | 3,525 |

The active statement assumes a nonzero test supported off the closed support and concludes strict positivity. Its proof obtains the half-mass estimate. The new inequality permits any nonnegative smooth real test of zero mass, even if its support meets the measure's support. It yields at least its full Liouville integral. In the finite estimate replace |1−w| ≤ 2 by the identity

    (1+cos t)(1−cos Nt) = sin²(t) |1+exp(it)+⋯+exp(i(N−1)t)|².

The first mode vanishes. The remaining shifted cosine moments converge to zero. The right side is bounded by the original square and yields the stronger bound. The exact gap integral and the flat torus argument for optimality are in [the English proof](../support.tex). Those two additional steps are not asserted by sharpGap.
