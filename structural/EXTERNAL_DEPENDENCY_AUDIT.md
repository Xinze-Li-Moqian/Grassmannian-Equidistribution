# External dependency audit

A direct admission is a project theorem whose body references sorryAx. One theorem can supply several downstream clauses. Each of the following seven files is unchanged from 0980bccf and the canonical source. The statement hashes are checked as well. The result is conditional on these seven mathematical inputs.

| Exact Lean statement | Direct users in the principal closures | Necessary consequence in this route |
|---|---|---|
| [Bonahon](../formalization/Grassmannian/External/Bonahon.lean) | bonahon_density_and_pairing, bonahon_of_holomorphic_cocompact, upstairs_pairing_properties | Single closed-current approximation and continuous crossing pairing including multiplicity on the cover. Finite sums of orbits alone do not give the individual limit. |
| [GenericJets](../formalization/Grassmannian/External/GenericJets.lean) | selectGenericJets | Simultaneous return nondegeneracy, twist and transversality on a residual set. Area preservation alone does not imply twist. |
| [Homoclinics](../formalization/Grassmannian/External/Homoclinics.lean) | homoclinicPoint | Off-orbit homoclinic return for the chosen hyperbolic trajectory. Transversality then uses the generic data. |
| [LiStaffa](../formalization/Grassmannian/External/LiStaffa.lean) | genericBase | Residual base equidistribution. One cluster suffices for the orbit hit, while the main reduction uses a sequence. |
| [StableGraph](../formalization/Grassmannian/External/StableGraph.lean) | stable_graph_of_diagonal | Local analytic stable graph with control of iterates. Smoothness alone is insufficient for the analytic identity argument. |
| [WhitneyApproximation](../formalization/Grassmannian/External/WhitneyApproximation.lean) | approximate_tests | Analytic approximation of finitely many data with the required derivative control. Only the final rigidity approximation remains in 4.4. |
| [WhitneyEmbedding](../formalization/Grassmannian/External/WhitneyEmbedding.lean) | analyticModel | A compatible analytic model and an analytic embedding with injective differential. |

The full previous assessments and narrower requirements are recorded in [the earlier audit](../research/EXTERNAL_DEPENDENCIES.md). Its statements concerning the number of approximations and the status of smooth support are historical. All three graph directories contain the exact dependency sets in summary.json. In the new graph, 1.4 uses Bonahon only, 1.3 uses the remaining six, and 1.1 and 1.2 use all seven. No admitted theorem is shared by all four. Their common dependency set can contain the symbol sorryAx through different theorem bodies.

## Two historical inputs

The previous four results bypassed both admissions. The entire previous library still contained them. The smooth support inclusion is now proved, has no path to sorryAx, and is used in the rigidity proof. The stronger general singular-support theorem for arbitrary distributions is not proved. The positive-mode continuation argument proves the case the project needs. It does not prove the historical general chart continuation statement. Both old statements and their exact contexts are recoverable at 0980bccf. Neither is a declaration of the new active library.

The source verifier checks the seven expected sites and rejects any other direct admission or local axiom. The compiled graph traversals also inspect all reachable upstream constants, the types of the admitted statements and the four theorem types. See [the independent counter](second/check.py), [paths and masks](second/audit.json) and [the axiom output](result/Graph.log).
