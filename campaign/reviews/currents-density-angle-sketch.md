# Lead 4 GE-S4-densityAngle sketch

Codex / gpt-6.2-sol / high. Shared checkout `formalize-thm11`. Lead Task task_fe941e125b86, Dispatch ctx_58bf1285d338, Run run_e20c634ce13c.

`GrassmannianYangyang.Provider.liouvilleCrossingDensity` implements the frozen `GrassmannianYangyang.liouvilleCrossingDensity` interface. The geometric flow-box law comes from `GrassmannianYangyang.liouvilleCrossingFlowBox` (GE-S4-densityBox). Lead 5 owns that child. The parent’s reusable local-to-global measure and angular arguments live in `GrassmannianYangyang.Library.Measures.TransverseCounting`. The frozen declaration remains with the coordinator.

The oriented formula uses the supplied product disintegration to compare the lifted phase measure of each strip with the translated time intervals of visiting paths. Freeness and compact return-time bounds give slices with unique orbit hits. Taking a countable disjoint refinement counts the visits on Borel parameter sets. The angle fold adds the two oriented contributions. For the complete-line marginal, geodesics with distinct ranges use the linked-crossing criterion, and the isometry of lifted unit-speed parametrizations identifies both the endpoints and tangential velocities on a common range. Local orthonormal frames and countable additivity give the claimed marginal on Borel arclength sets. This follows the reviewed expansion and `paper/sections/04-currents.tex:135–143`.

| Check | Exit | Evidence |
| --- | --- | --- |
| Per-file library compilation with `lake env lean -o` | 0 | `formalization_Yangyang/.lake/logs/lead4-transverse-counting.log` |
| Per-file provider compilation with `lake env lean -o` | 0 | `formalization_Yangyang/.lake/logs/lead4-crossing-density-cover.log` |
| Quality report with linters on both files | 0 | `formalization_Yangyang/.lake/logs/lead4-density-angle-quality.json` |
| Scoped `check_blueprint.py --root ../blueprint --lean GE-S4-densityAngle --no-build` | 0 | `formalization_Yangyang/.lake/logs/lead4-density-angle-sketch-check.log` |

Intake registered the five audited dependencies from the scoped check. GE-D1-area, GE-D1-liouville and GE-D1-admissible enter the normalization and invariance argument. GE-D1-reverse enters the two tangential cases. GE-S4-min supplies the unit-speed isometry on the universal cover. The rerun reported `OK   GE-S4-densityAngle: sketched`. GE-S4-densityBox is the sole unfinished direct proof input for linkage and formalization.

The quality report found zero failing files and flagged the 1,008-line provider as eight lines over the preferred file length.
