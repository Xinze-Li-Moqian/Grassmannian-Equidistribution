# Reading the compiled dependency hypergraphs

[Main](baseline/deps.tsv.gz) · [Eight inputs](eight/deps.tsv.gz) · [Seven inputs](optimized/deps.tsv.gz) · [Alternative bodies](alternatives.json)

## Format

The extraction program is the repository's [Graph.lean](../formalization/tools/Graph.lean), unchanged from main. It imports the built library, seeds the queue with module declarations including private names, and walks the expressions of referenced constants through the upstream environment. Read the gzip stream as UTF-8 TSV with no quoting. IDs start at zero within each export. Names, owner modules and compiled types are the comparison keys across builds. Avoid joining on ID.

| Column | Meaning |
|---|---|
| id, name, module | Local row index, escaped Lean name and owning module |
| kind | thm, def, inductive, ctor, rec, opaque, axiom or quot |
| isInstance, isClass | Typeclass roles |
| typeNodes, bodyNodes | Lean Expr.numObjs for the type and for the value if present |
| type | All direct constants in the type, including hypotheses |
| value | All direct constants of the value, including proof terms and implicit arguments |
| structural | Additional links from inductives to constructors and recursors to their inductives |

A declaration is a head with one AND hyperedge per nonempty dependency column. The columns must all hold. A theorem has a statement component (type) and a separate derivation (value). Proposition-valued definitions can be identified with the predicate bit in depth.tsv, which checks for a literal Prop result after peeling binders. This is syntactic and does not unfold aliases. Theorems and propositions are not interchangeable counts. A directly admitted theorem has a value edge containing the ID of sorryAx. The nine heads remain distinct, even though the underlying constant is shared. The three standard logical axioms are tracked separately.

The OR choices are the complete alternative builds for the same root statements. In alternatives.json the graph, ID and bodyAND fields also locate changed local bodies for matching theorem names and type hashes. Repeated references across portfolios can be the same body. The hash is only a screening aid for local lemmas. The [separate structural signature comparison](local-signatures.json) confirms matching compiled types across all three revisions for all eleven indexed local theorems. The public checks also cover the four roots, all four target definitions and the nine inputs. A change in a transitive proof need not change the immediate body of the root. No projection from a conjunction, individual entry in bodyAND or automatically generated proof is treated as an alternative. Mixing versions would require recompiling the combined candidate.

## Computation

[analyze.py](analyze.py) takes unions of all three columns, closes each public root, then computes union and intersection. Project scope follows module ownership. Generated congruence lemmas can be mentioned in a project module's data despite having an upstream owner. The independent report names exported rows outside the owner-based library closure. Counts of rows in the export and of declarations reachable from the project can therefore differ. Upstream counts group by first module component and include implicit dependencies.

A depth in the constant graph counts vertices of a longest path after strongly connected components are contracted. Weights are one for each component, one only for components with project declarations, or one only for components with project theorem declarations, respectively. The arrays in analysis.criticalPaths use this order and contain one witness per root and weight. Expression depths are different. [Depth.lean](Depth.lean) counts vertices down to a leaf, using the exact unsaturated expression depth plus one, then memoized descent for saturated entries. Expr.numObjs counts shared objects within each expression. Summing across declarations charges each body separately. These figures measure elaborated terms, not tactic executions, source tokens, physical allocations, reduction time or a lower bound on kernel work.

For dominators, a virtual source points at all four principal declarations. Intersect predecessor dominator sets to a fixed point on the local graph with edges pointing toward prerequisites. A cut row gives a name, the local declaration count and the local theorem-body objects dominated, including the vertex itself. Replacing the proof at that vertex may still need many of those dependencies. Cuts are opportunity estimates. Exact repeated value-premise sets with at least three local premises are a limited form of subgraph matching. In-degree counts immediate users. A single-use theorem has exactly one immediate user in the union.

## Findings and hypotheses

The reference [metrics](baseline/metrics.json) give the following evidence.

* One 42-theorem chain goes through 1.2, 1.1, 1.4, diagonal selection, simultaneous moments, penalty maximization, length comparison, Crofton, crossing, Morse tracking and hyperbolic segment contraction. The deepest path with upstream components has length 364. Shortening the estimates left the long geometric chain in place. A direct endpoint separation bound would attack this chain closer to its source.
* The two large branch cuts are nearbyOrbitApproximation (2,737 declarations and 6,964,784 theorem objects) and denseRigidity (2,023 and 6,061,606). Their roles are different. The first selects single orbits and the second forces uniqueness. Removing one would not establish the other theorem.
* selectPrimeMark alone dominates 281 declarations and 1,114,813 objects. Within this region conjugateMember dominates 149 and 450,714. The consumer needs one tested mark. It can use an open support hit after analytic approximation, with no length fraction, primitivity or full perturbation rectangle in the returned result. This also removes the only route from the four targets to the smooth regularity input.
* analyticRigidity dominates 606 declarations and 2,350,223 objects. An analytic stable axis already exists. The second construction of stable and unstable graphs for differentiable crossings can be bypassed by separating a continuous germ. The compiled input count alone would miss this gain because one analytic call to the same bundled graph theorem remains.
* The highest single-use theorem was kleinArea_kleinProj with 109,934 objects. Centering the map revealed a projective area identity. Counting the two helper proofs still leaves a large net reduction. The next two expensive single-use results, the elliptic jet conversion and selectGenericJets, indicate that a smaller surface jet interface warrants further investigation.
* There were 2,834 single-use local theorems and 124 groups with repeated premise sets. For instance geodesic, exists_flow_ne and exists_lift_unit use the same local premises but draw different conclusions. Matching premises alone gives no license to identify proofs. In contrast two uses of the same doubled transversal really did admit a shared argument.
* SmoothMetric has 1,266 immediate local users, UnitSphere 686 and UnitTangent 482. Generated proof fields dominate the theorem rankings. Among named infrastructure lemmas sphereBorel has 205 users and continuous_metric 89. Changing a representation here would propagate widely into fixed definitions. Reusing the existing probability and Baire interfaces was the safer hypothesis to test.

The common local intersection on main has 652 declarations and 866,508 theorem objects. The mathematical admissions of 1.3 and 1.4 are disjoint, even though their closures reach the same Lean sorryAx. Count the union only once. The entire union is reachable from 1.2, but including the other roots as independent entrances prevents attributing their work to 1.1. Compare the [eight](eight/metrics.json) and [seven](optimized/metrics.json) critical paths and cuts with the [full numerical tables](COMPLEXITY_COMPARISON.md).

## Final graph and extraction checks

The seven-input graph has 2,782 single-use theorems and 123 repeated premise patterns. The local theorem chain for 1.3 drops from 35 to 30. The maximum of 42 remains on the 1.4 route through 1.1 and 1.2. The largest remaining cuts are nearbyOrbitApproximation with 2,724 declarations and denseRigidity with 1,961. The 576 declarations dominated by diagonalMeasureLimit and the 460 dominated by angularRigidity are unchanged. This makes the limit-measure proof a good next target after the current and length estimates.

Each directory includes membership.tsv.gz. Look up its id in deps.tsv.gz. The rootMask is a bit sum, with values 1, 2, 4 and 8 for 1.1, 1.2, 1.3 and 1.4 respectively. The table contains exactly the union. Value 15 identifies the full intersection. Omitted IDs are outside the four closures. [certify.py](certify.py) regenerates the masks, checks all source hashes against the Git archives and records a SHA-256 of each uncompressed graph. The machine-readable cost and centrality results are in metrics.json, the independently counted sets of open inputs and signature digests in independent.json, and the project's own audit in summary.json.
