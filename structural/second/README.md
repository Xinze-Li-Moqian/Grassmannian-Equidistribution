# Second count of compiled dependencies

This review starts from the uncompressed rows exported by Graph.lean.
It compares the archived graph for 0980bccf with the structural revision.
The new counter imports no project code. It contracts cycles by Gabow’s
path algorithm, labels each component with a bit for each selected root,
then propagates the bits in order from users to dependencies. Hyperedges
count each nonempty group of type, body or inductive links once.
The proof object column sums the expression object counts in project theorem
bodies, including generated lemmas. It excludes imported library bodies and
declaration types. The JSON also separates statement and definition objects.

## Closures

Entries include the root. Shared means intersection across the four results.
Changes in proof objects are relative to the archived version.

| Root | All declarations | Project | Theorems | Definitions | Hyperedges | Proof objects | Change | Inputs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| theorem11 | 125,230 | 5,431 | 4,613 | 772 | 10,812 | 13,013,773 | -652,347 (-4.77%) | 7 |
| corollary12 | 125,334 | 5,452 | 4,633 | 773 | 10,854 | 13,096,344 | -652,347 (-4.74%) | 7 |
| theorem13 | 97,684 | 2,582 | 2,227 | 327 | 5,149 | 5,966,607 | -462,756 (-7.20%) | 6 |
| theorem14 | 119,932 | 3,483 | 2,930 | 531 | 6,929 | 7,900,317 | -190,020 (-2.35%) | 1 |
| union | 125,334 | 5,452 | 4,633 | 773 | 10,854 | 13,096,344 | -652,347 (-4.74%) | 7 |
| shared | 92,460 | 651 | 560 | 87 | 1,300 | 866,925 | -429 (-0.05%) | 0 |
| library | 129,236 | 8,765 | 5,786 | 2,910 | 17,480 | 13,892,373 | -1,279,815 (-8.44%) | 7 |
| supportInclusion | 74,247 | 1,009 | 867 | 132 | 2,013 | 1,828,477 | -257,376 (-12.34%) | 0 |
| conjugateMember | 74,917 | 1,107 | 949 | 148 | 2,209 | 1,942,958 | -166,066 (-7.87%) | 0 |
| conjugate_fraction | 74,915 | 1,108 | 951 | 147 | 2,211 | 1,950,620 | -166,066 (-7.85%) | 0 |
| denseRigidity | 96,393 | 2,539 | 2,186 | 325 | 5,063 | 5,899,455 | -478,243 (-7.50%) | 6 |
| analyticRigidity | 79,448 | 1,531 | 1,310 | 203 | 3,053 | 3,291,764 | -239,947 (-6.79%) | 1 |
| positivePart | 75,107 | 1,128 | 962 | 152 | 2,249 | 2,433,473 | -212,206 (-8.02%) | 0 |
| clear | 71,545 | 792 | 669 | 111 | 1,578 | 1,676,772 | -193,250 (-10.33%) | 0 |
| arc_unique | 48,994 | 14 | 13 | 1 | 28 | 7,869 | -13,279 (-62.79%) | 0 |

## Lemma 3.1

The old support proof reached externalSingularSupport and sat outside all
four principal closures. The new support proof reaches exactly the three
standard axioms propext, Classical.choice and Quot.sound. Neither sorryAx
nor any admitted theorem occurs in it. Its use is verified separately by
shortest paths following body references only. A path cannot arise solely
from an import, theorem type or inductive link.

* theorem11 → theorem13 → denseRigidity → densityOnModel → conjugateMember → supportInclusion
* corollary12 → theorem11 → theorem13 → denseRigidity → densityOnModel → conjugateMember → supportInclusion
* theorem13 → denseRigidity → densityOnModel → conjugateMember → supportInclusion
* theorem14 does not reach the lemma, even with all link types.

The seven remaining admissions for the union are the same seven as before.
The archived library as a whole contained nine. All current admission
sites are theorem bodies. The joint closure of the four statement types
has no admissions. The intersection contains sorryAx via disjoint
admissions, which is distinct from sharing a single admitted statement.

## Where costs changed

The union loses 152 local declarations but gains 111 upstream
declarations. The support closure alone loses 121 local declarations
and gains 610 upstream declarations, hence its total declaration
count grows by 489 while its local theorem bodies shrink. This is
a tradeoff. These counts do not price the upstream bodies. The
maximum dependency depth in the union is unchanged at 364 components
overall, 43 counting only project components and 42 counting only
project theorem components.


| Closure | Bodies on added names | Bodies on removed names | Net change on retained names | Total change |
|---|---:|---:|---:|---:|
| supportInclusion | +240,554 | −502,619 | +4,689 | -257,376 |
| library | +273,833 | −1,511,586 | -42,062 | -1,279,815 |
| union | +345,906 | −958,208 | -40,045 | -652,347 |

A declaration name is the unit of matching, so generated names and moves
can affect the split. The complete delta also agrees with a separate
sum by owning module. The largest absolute changes in the union are

| Module | Change in reachable proof objects |
|---|---:|
| `Grassmannian.Paper.Theorem_1_3.Lemma_3_1.GapIdentity` | -121,989 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_3_1.Gap` | -100,917 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_4_1.AnalyticRepresentative` | -85,806 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Proof` | +72,247 |
| `Grassmannian.Paper.Theorem_1_4.Proposition_5_3.AngularMaximum` | -67,966 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_3_1.JacobiProbe` | +57,244 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Multiplier` | -52,908 |
| `Grassmannian.Paper.Theorem_1_4.Proposition_5_3.AngularDifferentiation` | -49,854 |
| `Grassmannian.Analysis.Microlocal.AnalyticMap` | -49,369 |
| `Grassmannian.Paper.Theorem_1_4.Proposition_6_2.Proof` | -44,982 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_3_1.AnalyticSupport` | -44,043 |
| `Grassmannian.Paper.Theorem_1_3.Lemma_4_1.Cone` | -38,969 |

## Reproduction

From the checkout root run

```sh
python3 structural/second/check.py structural/result/deps.tsv.gz > structural/second/audit.json
python3 structural/second/report.py > structural/second/README.md
```

The checker verifies the overlapping fields in adjacent summary.json
files when present. Each uncompressed graph has a SHA-256 digest recorded
in [audit.json](audit.json). Graph equality alone cannot prove statement
equality or kernel correctness. Those are separate Lean checks.
