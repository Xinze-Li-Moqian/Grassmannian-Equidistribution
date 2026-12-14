# Currents crossings and lifts freeze audit

All nine freeze records match the reviewed candidate. This supplements the [intake packet](currents-crossings-and-lifts-statement-v1.md) at 1ee9b11. I authored no target material.

## Publication

The published report at c15ae6dfbe90 matches the intake digest.

~~~text
$ git log --format='%h %s' c15ae6dfbe90..c0968d40b8a9 -- blueprint/nodes/GE-S4-lift.md blueprint/nodes/GE-S4-domain.md blueprint/nodes/GE-S4-actual.md blueprint/nodes/GE-S4-densityAngle.md blueprint/nodes/GE-S4-linked.md blueprint/nodes/GE-S4-radon.md blueprint/nodes/GE-S4-test.md blueprint/nodes/GE-S4-count.md blueprint/nodes/GE-S4-local.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean && git show c15ae6dfbe90:campaign/reviews/currents-crossings-and-lifts-statement-v1.md | shasum -a 256
exit 0
c0968d40b Freeze GE-S4-local after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
6f1a7c70d Freeze GE-S4-count after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
9743151e5 Freeze GE-S4-test after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
63b1a3f2f Freeze GE-S4-linked after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
26412a924 Freeze GE-S4-densityAngle after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
87a644fa5 Expand lifted disintegration, endpoint Radon mass and linked-pair domains
b835bcb22 Freeze GE-S4-actual after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
352b0e815 Freeze GE-S4-domain after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
aad111942 Freeze GE-S4-lift after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
59a5001f9 Freeze GE-S4-radon after its independent statement review (ctx_1fb1504e6d65, campaign/reviews/currents-crossings-and-lifts-statement-v1.md)
8e5880ef6a480e9f4e231e360007eaf6b23fc419f98f2b827a6fbe36e13713ba  -
~~~

## Individual freezes

Each published node added only the reviewer’s PASS. Each freeze then changed only status and fingerprint. The frozen modules and published report remained byte-identical at each respective freeze.

~~~text
$ python3 -c 'import re,subprocess as sp
def blob(rev,path):return sp.check_output(['"'"'git'"'"','"'"'show'"'"',rev+'"'"':'"'"'+path])
for f in ['"'"'c0968d40b'"'"', '"'"'6f1a7c70d'"'"', '"'"'9743151e5'"'"', '"'"'63b1a3f2f'"'"', '"'"'26412a924'"'"', '"'"'b835bcb22'"'"', '"'"'352b0e815'"'"', '"'"'aad111942'"'"', '"'"'59a5001f9'"'"']:
 n=sp.check_output(['"'"'git'"'"','"'"'show'"'"','"'"'-s'"'"','"'"'--format=%s'"'"',f],text=True).split()[1]
 path='"'"'blueprint/nodes/'"'"'+n+'"'"'.md'"'"'
 old,pub,new=[blob(rev,path) for rev in ['"'"'7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3'"'"','"'"'c15ae6dfbe90'"'"',f]]
 m='"'"'formalization_Yangyang/'"'"'+re.search(rb'"'"'^lean_module: (.+)$'"'"',pub,re.M)[1].decode().replace('"'"'.'"'"','"'"'/'"'"')+'"'"'.lean'"'"'
 line=b"- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md\n"
 assert pub in (old+line,old+b"\n"+line) and pub.split(b'"'"'## Review log'"'"')[-1].count(line)==1,path
 assert blob('"'"'7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3'"'"',m)==blob('"'"'c15ae6dfbe90'"'"',m)==blob(f,m)
 assert pub==blob(f+'"'"'^'"'"',path) and blob('"'"'c15ae6dfbe90'"'"','"'"'campaign/reviews/currents-crossings-and-lifts-statement-v1.md'"'"')==blob(f,'"'"'campaign/reviews/currents-crossings-and-lifts-statement-v1.md'"'"')
 assert new.count(b'"'"'status: statement-frozen'"'"')==new.count(b'"'"'lean_fingerprint:'"'"')==1
 assert re.sub(rb'"'"'^lean_fingerprint: .+\n'"'"',b'"'"''"'"',new,flags=re.M).replace(b'"'"'status: statement-frozen'"'"',b'"'"'status: statement-specified'"'"')==pub
 print(n,f,'"'"'sole verdict, blank separators'"'"',len(pub)-len(old)-len(line),'"'"'only freeze metadata, module unchanged'"'"')'
exit 0
GE-S4-local c0968d40b sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-count 6f1a7c70d sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-test 9743151e5 sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-linked 63b1a3f2f sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-densityAngle 26412a924 sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-actual b835bcb22 sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-domain 352b0e815 sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-lift aad111942 sole verdict, blank separators 0 only freeze metadata, module unchanged
GE-S4-radon 59a5001f9 sole verdict, blank separators 0 only freeze metadata, module unchanged
~~~

## Intervening expansion

Commit 87a644fa5 changed domain, lift and radon after their individual freezes. Comparing each node to its own freeze isolates those later edits. All nine Lean modules still matched the candidate at c0968d40b8a9.

~~~text
$ git show --stat --oneline 87a644fa5 -- blueprint/nodes/GE-S4-lift.md blueprint/nodes/GE-S4-domain.md blueprint/nodes/GE-S4-actual.md blueprint/nodes/GE-S4-densityAngle.md blueprint/nodes/GE-S4-linked.md blueprint/nodes/GE-S4-radon.md blueprint/nodes/GE-S4-test.md blueprint/nodes/GE-S4-count.md blueprint/nodes/GE-S4-local.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean && git diff --exit-code 7ff08f45f90192fafa5ab66fb5b3d3b5f0c032f3 c0968d40b8a9 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/TransverseDisintegration.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ActualCrossingIntersection.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleCrossingDensity.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LinkedCrossingCriterion.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentTestRepresentation.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalLiftConvergence.lean
exit 0
87a644fa5 Expand lifted disintegration, endpoint Radon mass and linked-pair domains
 blueprint/nodes/GE-S4-domain.md | 37 ++++++++++++++-----------------
 blueprint/nodes/GE-S4-lift.md   | 49 +++++++++++++++++++++++++++--------------
 blueprint/nodes/GE-S4-radon.md  | 44 +++++++++++++++++++-----------------
 3 files changed, 74 insertions(+), 56 deletions(-)
~~~
