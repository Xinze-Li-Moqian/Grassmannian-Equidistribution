# Structural comparison

## The active route

| Part | 0980bccf | 591bbff1 | Scope |
|---|---|---|---|
| Support | Analytic support on the main path, an admitted singular-support result off that path | A finite Fejér estimate, transported tests, two Jacobi probes and signed minors | All smooth metrics, no admission |
| Corollary 3.2 | Quantitative consequence available separately | The same bound now supplies the prime orbit on the main path | Stronger probability bound preserved |
| Density | First analytic approximation, compactness transfer and second approximation | Generic selection directly, then approximation inside the open marked locus | One analytic approximation retained |
| Analyticity | Analytic multiplier theorem, general chart transport and strict positivity | Scalar distribution in the cone estimate, one-way transport, three-time negativity | Verified wavefront results retained |
| Local germ | Real Rolle argument | Real Rolle with shared steps | No analytic factorization |
| Propagation | Rational multiplier and subsequent recovery | Product of finitely many disk rotations, evaluation at zero and smooth-test extension | Sufficient absolute summability checked at the call site |
| Selection and currents | Existing proof | Same proof | No change to 1.4 |
| Other applications | Separate alternatives, examples and applications imported by umbrella | Recoverable from 0980bccf | Not counted as mathematical savings |

## Accounting

The old import closure of Paper.Main had 102,124 lines. The new one has 99,773. The difference is 2,351. Modules totaling 3,542 former core lines left the active tree. Seven previously separate files totaling 767 lines in their new versions entered the core. The remaining changes, including five new files, add 424 net lines. Import reachability counts entire modules and differs from proof reachability.

Outside Paper.Main, 4,740 lines of formerly separate applications and variants became zero, and the umbrella went from 14 to 3 lines. Of these 4,740 lines, 3,952 left the tree and 788 entered the core, including one shortened proof. Thus the 7,102-line decline in active sources includes 4,751 lines of change outside the core. Deleting import declarations alone cannot establish a cheaper proof. See [measured proof terms](COMPLEXITY_COMPARISON.md).

| Directory | Previous | Current |
|---|---:|---:|
| Lemma_3_1 | 2,330 | 1,132 |
| Lemma_4_1 | 4,610 | 3,588 |
| Proposition_4_2 | 4,439 | 1,917 |
| Proposition_4_4 | 3,965 | 3,849 |
| Analysis/Microlocal | 3,081 | 2,829 |

These directory totals overlap with the core and archive accounting. The former independent smooth-crossing and continuation variants account for 2,393 lines of the Proposition 4.2 total. The [B](B.md) and [C](C.md) experiments use different, explicitly listed sets of files.

## Recovery and provenance

The complete former target and all 38 retired files are recoverable from 0980bccf. The [machine-readable manifest](evidence.json) records their exact relative paths, SHA-256 digests, former core membership and line counts. For example, to recover an independent example into a temporary file use

    git show 0980bccf:formalization/Grassmannian/Paper/Examples/TorusCounterexample.lean > /tmp/TorusCounterexample.lean

The same archive preserves cap variance, affine moments, smooth crossing, the earlier weak matrix transport, Fourier frame-change identities and positive-square arguments. They have mathematical value independent of the current four entry points. No active module imports the archive.

The main baseline is 3499e9c5. The remote formalize-thm11 branch was independently read in a temporary clone at 49ca464f3be5f10c6beed984515eb30b55c01c8a, matching [the migration record](../../archive/lean/MIGRATION.md). The local tracking ref was stale at 41ea9e6a. Yangyang Li's provider sources include the cotangent transport argument, positive part, regularity and homoclinic arguments. The revised proof reuses the underlying cotangent calculation and chart machinery through the canonical integration. The generic support provider using positive solutions and the earlier general analytic-local multiplier route are superseded here. This comparison uses the canonical integration as the Lean baseline, with no source overlay from a collaborator branch.
