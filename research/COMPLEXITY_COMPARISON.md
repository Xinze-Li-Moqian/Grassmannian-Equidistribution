# Complexity comparison

Main is `3499e9c5`, Eight is `51b3f235` and Seven is `8ceee42a`. Changes are signed. A smaller value is preferable for each measured cost. All three use the same public statements and pinned packages. The independent type and source comparisons are assertions in [compare.py](compare.py).

## Whole source and clean compilation

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| files | 562 | 567 | 571 | +0.890% | +1.601% |
| lines | 106,827 | 106,313 | 106,878 | -0.481% | +0.048% |
| bytes | 5,727,696 | 5,695,509 | 5,723,366 | -0.562% | -0.076% |
| Wall seconds | 335.65 | 354.89 | 388.66 | +5.732% | +15.796% |
| Peak child RSS, bytes | 2,177,548,288 | 2,145,435,648 | 2,144,944,128 | -1.475% | -1.497% |

Count every Lean source in the Grassmannian target, including independent results, generated declarations in the compiled metrics, and the umbrella import. Source totals exclude audit programs. One fresh project build per revision with six Lean threads used the same upstream cache. Darwin reports the maximum resident set of a child via getrusage, not aggregate concurrent memory. Build wall time includes Lake work, elaboration, kernel checks and output. It excludes graph extraction and separate replay. Builds and audits overlapped under variable load. These timings are observations only. No isolated elaborator timing, speedup or memory advantage is inferred.

## Union of the four results

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 5,680 | 5,589 | 5,604 | -1.602% | -1.338% |
| With upstream | 125,456 | 125,351 | 125,375 | -0.084% | -0.065% |
| Theorem declarations | 4,840 | 4,754 | 4,771 | -1.777% | -1.426% |
| Definitions | 796 | 791 | 789 | -0.628% | -0.879% |
| Of which return Prop | 109 | 109 | 109 | = | = |
| Local hyperedges | 11,310 | 11,128 | 11,158 | -1.609% | -1.344% |
| With upstream, edges | 248,493 | 248,283 | 248,331 | -0.085% | -0.065% |
| Theorem body objects | 14,462,243 | 13,817,862 | 13,748,691 | -4.456% | -4.934% |
| Theorem type objects | 2,581,213 | 2,501,910 | 2,493,516 | -3.072% | -3.398% |
| Definition body objects | 388,407 | 388,380 | 381,817 | -0.007% | -1.697% |
| Upstream theorem objects | 49,314,676 | 49,309,098 | 49,305,603 | -0.011% | -0.018% |
| Max proof depth | 386 | 345 | 345 | -10.622% | -10.622% |
| Max local type depth | 132 | 132 | 132 | = | = |
| Theorem dependency depth | 42 | 42 | 42 | = | = |
| Local dependency depth | 43 | 43 | 43 | = | = |
| Full dependency depth | 364 | 364 | 364 | = | = |
| Distinct admitted inputs | 9 | 8 | 7 | -11.111% | -22.222% |

## Entire library

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 9,123 | 9,099 | 9,199 | -0.263% | +0.833% |
| With upstream | 129,553 | 129,522 | 129,637 | -0.024% | +0.065% |
| Theorem declarations | 6,070 | 6,032 | 6,067 | -0.626% | -0.049% |
| Definitions | 2,984 | 2,998 | 3,063 | +0.469% | +2.647% |
| Of which return Prop | 118 | 118 | 118 | = | = |
| Local hyperedges | 18,195 | 18,147 | 18,347 | -0.264% | +0.835% |
| With upstream, edges | 256,630 | 256,568 | 256,798 | -0.024% | +0.065% |
| Theorem body objects | 15,227,689 | 15,112,852 | 15,172,188 | -0.754% | -0.364% |
| Theorem type objects | 2,922,194 | 2,923,602 | 2,935,459 | +0.048% | +0.454% |
| Definition body objects | 1,040,356 | 1,043,967 | 1,059,326 | +0.347% | +1.823% |
| Upstream theorem objects | 49,574,080 | 49,570,222 | 49,573,832 | -0.008% | -0.001% |
| Max proof depth | 386 | 345 | 345 | -10.622% | -10.622% |
| Max local type depth | 132 | 132 | 132 | = | = |
| Theorem dependency depth | 42 | 42 | 42 | = | = |
| Local dependency depth | 43 | 43 | 43 | = | = |
| Full dependency depth | 364 | 364 | 364 | = | = |
| Distinct admitted inputs | 9 | 9 | 9 | = | = |

## Intersection of the four closures

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 652 | 652 | 652 | = | = |
| With upstream | 91,688 | 91,684 | 91,840 | -0.004% | +0.166% |
| Theorem declarations | 561 | 561 | 561 | = | = |
| Definitions | 87 | 87 | 87 | = | = |
| Of which return Prop | 6 | 6 | 6 | = | = |
| Local hyperedges | 1,302 | 1,302 | 1,302 | = | = |
| With upstream, edges | 181,197 | 181,189 | 181,499 | -0.004% | +0.167% |
| Theorem body objects | 866,508 | 867,354 | 867,354 | +0.098% | +0.098% |
| Theorem type objects | 239,971 | 240,112 | 240,112 | +0.059% | +0.059% |
| Definition body objects | 42,974 | 42,974 | 42,974 | = | = |
| Upstream theorem objects | 26,792,180 | 26,790,809 | 26,979,365 | -0.005% | +0.699% |
| Max proof depth | 173 | 173 | 173 | = | = |
| Max local type depth | 116 | 116 | 116 | = | = |
| Theorem dependency depth | 16 | 16 | 16 | = | = |
| Local dependency depth | 20 | 20 | 20 | = | = |
| Full dependency depth | 340 | 340 | 340 | = | = |
| Distinct admitted inputs | 0 | 0 | 0 | = | = |

## 1.1

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 5,657 | 5,568 | 5,583 | -1.573% | -1.308% |
| With upstream | 125,350 | 125,247 | 125,271 | -0.082% | -0.063% |
| Theorem declarations | 4,818 | 4,734 | 4,751 | -1.743% | -1.391% |
| Definitions | 795 | 790 | 788 | -0.629% | -0.881% |
| Of which return Prop | 108 | 108 | 108 | = | = |
| Local hyperedges | 11,264 | 11,086 | 11,116 | -1.580% | -1.314% |
| With upstream, edges | 248,281 | 248,075 | 248,123 | -0.083% | -0.064% |
| Theorem body objects | 14,377,238 | 13,735,291 | 13,666,120 | -4.465% | -4.946% |
| Theorem type objects | 2,568,652 | 2,489,587 | 2,481,193 | -3.078% | -3.405% |
| Definition body objects | 387,354 | 387,327 | 380,764 | -0.007% | -1.701% |
| Upstream theorem objects | 49,246,485 | 49,240,907 | 49,237,412 | -0.011% | -0.018% |
| Max proof depth | 386 | 345 | 345 | -10.622% | -10.622% |
| Max local type depth | 132 | 132 | 132 | = | = |
| Theorem dependency depth | 41 | 41 | 41 | = | = |
| Local dependency depth | 42 | 42 | 42 | = | = |
| Full dependency depth | 363 | 363 | 363 | = | = |
| Distinct admitted inputs | 9 | 8 | 7 | -11.111% | -22.222% |

## 1.2

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 5,680 | 5,589 | 5,604 | -1.602% | -1.338% |
| With upstream | 125,456 | 125,351 | 125,375 | -0.084% | -0.065% |
| Theorem declarations | 4,840 | 4,754 | 4,771 | -1.777% | -1.426% |
| Definitions | 796 | 791 | 789 | -0.628% | -0.879% |
| Of which return Prop | 109 | 109 | 109 | = | = |
| Local hyperedges | 11,310 | 11,128 | 11,158 | -1.609% | -1.344% |
| With upstream, edges | 248,493 | 248,283 | 248,331 | -0.085% | -0.065% |
| Theorem body objects | 14,462,243 | 13,817,862 | 13,748,691 | -4.456% | -4.934% |
| Theorem type objects | 2,581,213 | 2,501,910 | 2,493,516 | -3.072% | -3.398% |
| Definition body objects | 388,407 | 388,380 | 381,817 | -0.007% | -1.697% |
| Upstream theorem objects | 49,314,676 | 49,309,098 | 49,305,603 | -0.011% | -0.018% |
| Max proof depth | 386 | 345 | 345 | -10.622% | -10.622% |
| Max local type depth | 132 | 132 | 132 | = | = |
| Theorem dependency depth | 42 | 42 | 42 | = | = |
| Local dependency depth | 43 | 43 | 43 | = | = |
| Full dependency depth | 364 | 364 | 364 | = | = |
| Distinct admitted inputs | 9 | 8 | 7 | -11.111% | -22.222% |

## 1.3

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 2,734 | 2,658 | 2,673 | -2.780% | -2.231% |
| With upstream | 97,012 | 96,922 | 97,102 | -0.093% | +0.093% |
| Theorem declarations | 2,367 | 2,295 | 2,312 | -3.042% | -2.324% |
| Definitions | 341 | 337 | 335 | -1.173% | -1.760% |
| Of which return Prop | 61 | 61 | 61 | = | = |
| Local hyperedges | 5,454 | 5,302 | 5,332 | -2.787% | -2.237% |
| With upstream, edges | 191,818 | 191,638 | 191,996 | -0.094% | +0.093% |
| Theorem body objects | 6,997,433 | 6,498,534 | 6,429,363 | -7.130% | -8.118% |
| Theorem type objects | 1,310,873 | 1,235,981 | 1,227,587 | -5.713% | -6.353% |
| Definition body objects | 176,285 | 176,429 | 169,866 | +0.082% | -3.641% |
| Upstream theorem objects | 28,995,888 | 28,990,223 | 29,175,284 | -0.020% | +0.619% |
| Max proof depth | 345 | 345 | 345 | = | = |
| Max local type depth | 121 | 121 | 121 | = | = |
| Theorem dependency depth | 34 | 30 | 30 | -11.765% | -11.765% |
| Local dependency depth | 36 | 32 | 32 | -11.111% | -11.111% |
| Full dependency depth | 353 | 348 | 348 | -1.416% | -1.416% |
| Distinct admitted inputs | 8 | 7 | 6 | -12.500% | -25.000% |

## 1.4

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Local declarations | 3,558 | 3,545 | 3,545 | -0.365% | -0.365% |
| With upstream | 119,952 | 119,935 | 119,935 | -0.014% | -0.014% |
| Theorem declarations | 2,996 | 2,984 | 2,984 | -0.401% | -0.401% |
| Definitions | 540 | 539 | 539 | -0.185% | -0.185% |
| Of which return Prop | 52 | 52 | 52 | = | = |
| Local hyperedges | 7,078 | 7,052 | 7,052 | -0.367% | -0.367% |
| With upstream, edges | 237,512 | 237,478 | 237,478 | -0.014% | -0.014% |
| Theorem body objects | 8,232,539 | 8,090,337 | 8,090,337 | -1.727% | -1.727% |
| Theorem type objects | 1,493,504 | 1,489,472 | 1,489,472 | -0.270% | -0.270% |
| Definition body objects | 253,211 | 253,040 | 253,040 | -0.068% | -0.068% |
| Upstream theorem objects | 47,026,979 | 47,025,695 | 47,025,695 | -0.003% | -0.003% |
| Max proof depth | 386 | 278 | 278 | -27.979% | -27.979% |
| Max local type depth | 132 | 132 | 132 | = | = |
| Theorem dependency depth | 40 | 40 | 40 | = | = |
| Local dependency depth | 41 | 41 | 41 | = | = |
| Full dependency depth | 362 | 362 | 362 | = | = |
| Distinct admitted inputs | 1 | 1 | 1 | = | = |

## Upstream declarations in the union

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Aesop | 3 | 3 | 3 | = | = |
| Batteries | 201 | 201 | 201 | = | = |
| Init | 8,299 | 8,299 | 8,299 | = | = |
| Mathlib | 93,120 | 93,108 | 93,118 | -0.013% | -0.002% |
| Std | 5 | 5 | 5 | = | = |
| TauCeti | 18,148 | 18,146 | 18,145 | -0.011% | -0.017% |

## Single theorem body objects

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Measures.kleinArea_kleinProj | 109,934 | 2,322 | 2,322 | -97.888% | -97.888% |
| analyticRigidity | 28,458 | 30,462 | 29,715 | +7.042% | +4.417% |
| conjugateMember | 4,749 | 7,056 | 7,056 | +48.579% | +48.579% |
| conjugate_fraction | 6,116 | 6,116 | 6,116 | = | = |
| continuation | 21,308 | 21,308 | 14,893 | = | -30.106% |
| denseRigidity | 3,388 | 3,388 | 3,388 | = | = |
| extendTests | 9,976 | 7,249 | 7,249 | -27.336% | -27.336% |
| fixedCurveCurrentSequence | 23,905 | 21,814 | 21,814 | -8.747% | -8.747% |
| nearbyOrbitApproximation | 30,834 | 30,834 | 30,834 | = | = |
| orientationCoverIntersection | 26,387 | 26,387 | 26,387 | = | = |
| penaltyMaximizers | 7,760 | 8,184 | 8,184 | +5.464% | +5.464% |
| positivePart | 31,930 | 31,930 | 31,930 | = | = |
| selectPrimeMark | 15,191 | 16,004 | 16,004 | +5.352% | +5.352% |
| simultaneousMoments | 6,811 | 6,811 | 6,811 | = | = |
| supportInclusion | 12,739 | 12,739 | 12,739 | = | = |
| uniformLengthConvergence | 7,491 | 7,636 | 7,636 | +1.936% | +1.936% |
| zeroGerm | 1,274 | 179 | 179 | -85.950% | -85.950% |

## Objects in individual local proof closures

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Measures.kleinArea_kleinProj | 112,249 | 17,345 | 17,345 | -84.548% | -84.548% |
| analyticRigidity | 4,052,013 | 3,573,927 | 3,531,711 | -11.799% | -12.841% |
| conjugateMember | 2,111,624 | 2,109,024 | 2,109,024 | -0.123% | -0.123% |
| conjugate_fraction | 2,106,875 | 2,116,686 | 2,116,686 | +0.466% | +0.466% |
| continuation | 1,452,206 | 1,452,206 | 1,457,053 | = | +0.334% |
| denseRigidity | 6,925,368 | 6,446,869 | 6,377,698 | -6.909% | -7.908% |
| extendTests | 25,794 | 27,823 | 27,823 | +7.866% | +7.866% |
| fixedCurveCurrentSequence | 3,200,557 | 3,085,303 | 3,085,303 | -3.601% | -3.601% |
| nearbyOrbitApproximation | 8,196,035 | 8,053,833 | 8,053,833 | -1.735% | -1.735% |
| orientationCoverIntersection | 722,867 | 722,867 | 722,867 | = | = |
| penaltyMaximizers | 3,378,058 | 3,356,963 | 3,356,963 | -0.624% | -0.624% |
| positivePart | 2,645,679 | 2,645,679 | 2,645,679 | = | = |
| selectPrimeMark | 3,297,008 | 3,288,710 | 3,288,710 | -0.252% | -0.252% |
| simultaneousMoments | 3,704,531 | 3,668,617 | 3,668,617 | -0.969% | -0.969% |
| supportInclusion | 2,076,042 | 2,085,853 | 2,085,853 | +0.473% | +0.473% |
| uniformLengthConvergence | 3,053,708 | 3,040,478 | 3,040,478 | -0.433% | -0.433% |
| zeroGerm | 29,862 | 4,077 | 4,077 | -86.347% | -86.347% |

## Declarations in individual local closures

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| Measures.kleinArea_kleinProj | 10 | 12 | 12 | +20.000% | +20.000% |
| analyticRigidity | 1,615 | 1,550 | 1,581 | -4.025% | -2.105% |
| conjugateMember | 1,165 | 1,164 | 1,164 | -0.086% | -0.086% |
| conjugate_fraction | 1,163 | 1,165 | 1,165 | +0.172% | +0.172% |
| continuation | 849 | 849 | 850 | = | +0.118% |
| denseRigidity | 2,687 | 2,632 | 2,647 | -2.047% | -1.489% |
| extendTests | 51 | 85 | 85 | +66.667% | +66.667% |
| fixedCurveCurrentSequence | 1,599 | 1,584 | 1,584 | -0.938% | -0.938% |
| nearbyOrbitApproximation | 3,538 | 3,525 | 3,525 | -0.367% | -0.367% |
| orientationCoverIntersection | 360 | 360 | 360 | = | = |
| penaltyMaximizers | 1,740 | 1,734 | 1,734 | -0.345% | -0.345% |
| positivePart | 1,160 | 1,160 | 1,160 | = | = |
| selectPrimeMark | 1,622 | 1,620 | 1,620 | -0.123% | -0.123% |
| simultaneousMoments | 1,867 | 1,859 | 1,859 | -0.428% | -0.428% |
| supportInclusion | 1,128 | 1,130 | 1,130 | +0.177% | +0.177% |
| uniformLengthConvergence | 1,653 | 1,648 | 1,648 | -0.302% | -0.302% |
| zeroGerm | 10 | 5 | 5 | -50.000% | -50.000% |

## Module theorem objects including auxiliary proofs

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| KleinModel | 251,938 | 157,525 | 157,525 | -37.475% | -37.475% |
| ExtendTests | 14,610 | 8,659 | 8,659 | -40.732% | -40.732% |
| ZeroGerm | 30,895 | 4,077 | 4,077 | -86.804% | -86.804% |
| SelectPrimeMark | 15,191 | 16,254 | 16,254 | +6.998% | +6.998% |
| UniformLengthConvergence | 27,241 | 13,958 | 13,958 | -48.761% | -48.761% |
| SimultaneousMoments | 34,918 | 19,503 | 19,503 | -44.146% | -44.146% |
| PenaltyMaximizers | 28,164 | 20,299 | 20,299 | -27.926% | -27.926% |
| FixedCurveCurrentSequence | 143,690 | 132,204 | 132,204 | -7.994% | -7.994% |
| OrientationCoverIntersection | 219,866 | 219,853 | 219,853 | -0.006% | -0.006% |
| Proposition_4_2.Continuation | 130,467 | 130,467 | 109,416 | = | -16.135% |
| Proposition_4_2.Recovery | 0 | 0 | 25,532 | = | new |
| ArcMoments | 0 | 0 | 21,027 | = | new |
| ArcBridge | 0 | 0 | 9,533 | = | new |
| Proposition_4_2.Propagate | 0 | 0 | 24,676 | = | new |

## Same modules restricted to the four results

| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |
|---|---:|---:|---:|---:|---:|
| KleinModel | 246,006 | 151,103 | 151,103 | -38.578% | -38.578% |
| ExtendTests | 14,375 | 7,905 | 7,905 | -45.009% | -45.009% |
| ZeroGerm | 29,862 | 3,898 | 3,898 | -86.947% | -86.947% |
| SelectPrimeMark | 15,191 | 0 | 0 | -100.000% | -100.000% |
| UniformLengthConvergence | 26,673 | 13,443 | 13,443 | -49.601% | -49.601% |
| SimultaneousMoments | 34,322 | 19,503 | 19,503 | -43.176% | -43.176% |
| PenaltyMaximizers | 28,164 | 20,299 | 20,299 | -27.926% | -27.926% |
| FixedCurveCurrentSequence | 143,142 | 131,757 | 131,757 | -7.954% | -7.954% |
| OrientationCoverIntersection | 217,681 | 217,681 | 217,681 | = | = |
| Proposition_4_2.Continuation | 129,850 | 129,850 | 0 | = | -100.000% |
| Proposition_4_2.Recovery | 0 | 0 | 25,532 | = | new |
| ArcMoments | 0 | 0 | 21,027 | = | new |
| ArcBridge | 0 | 0 | 9,533 | = | new |
| Proposition_4_2.Propagate | 0 | 0 | 24,676 | = | new |

Closures overlap. Summing their differences would double count savings. Module totals include private auxiliaries and are sensitive to file splits. In particular Recovery was extracted from Continuation. The union is the principal comparison. A zero for an absent file is a bookkeeping convention. New theorems and critical chains are listed in the individual metrics files.

## Selection

For each portfolio take all union costs above plus file, source line and byte counts, and the corresponding whole-library costs. Ignore noisy runtime for selection. Dominance requires componentwise weak improvement and a strict improvement somewhere. Library-wide costs preserve the cost of retaining independent mathematics.

On the static costs of the four-proof union alone the frontier is eight, optimized. The canonical version uses fewer source files than either candidate. Eight minimizes reachable declarations, edges and source length. Seven minimizes open inputs and union proof objects.

The nondominated portfolios among the three builds are baseline, eight, optimized. This frontier depends on the chosen measurements and explored proofs.
