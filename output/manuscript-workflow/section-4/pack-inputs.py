for name in (
 'REPORT.md','PROGRESS.md','RESUME.md','MATH.md','ISSUES.md','REFEREE.md','SOURCES.md','NOTATION.md','STYLE.md','CANDIDATES.md','verify.py','units.csv','assets.csv',
 'records/*.txt','records/*.csv','records/*.json','before/*.txt','before/*.csv','before/*.pdf','before/*.zip',
 'base/source.zip','base/source/**/*.tex','base/inputs.csv','base/revision.txt','base/units.csv','base/assets.csv','base/STYLE.md','base/pages/page-*.png',
 'stage0/statements.csv','stage0/source/sections/*.tex','checks/calibration-notes.md','checks/U0*-pilot.diff','checks/sector/figure.png','checks/specification/figure.png',
 'checks/previews/*.pdf','checks/previews/*.tex','checks/previews/*.png','candidates/*.tex','checks/reader/reader-qa.json','checks/reader/*.png','checks/verify-test.json',
 'supplied/*.tex','supplied/*.pdf','supplied/*.zip','supplied/preview.png',
 'final/source.zip','final/source/**/*.tex','final/pages/page-*.png','final/report.pdf','final/review.html','final/*.csv','final/*.json','final/manuscript.diff',
 'final/source-commit.txt','final/overleaf.txt','final/fonts.txt','final/info.txt','final/figure-*.pdf','final/figure-*.png',
 'reports/page-*.png','reports/fonts.txt','reports/report.log','reports/report.out','reports/*.tex','report-build.sh',
 'units/U???/paragraphs.csv','units/U???/review.md'):add(name)
for r in table(N/'records/unit-status.csv'):
 d=r['run']
 for suffix in ('result.json','change.diff','main.pdf','main.log','source/**/*.tex'):add(d+'/'+suffix)
for p in ('base','final','checks/remote','checks/stock'):
 for ext in ['pdf','log','aux','out','toc']:add(p+'/main.'+ext)
 for ext in ['aux','out','toc']:add(p+'/stable.'+ext)
assert len([n for n in names if n.startswith('units/') and n.endswith('/review.md')])==25
assert not [n for n in names if any(x in n for x in ['.git','live.path','local-files','AGENTS.md','review-package','preflight','status.txt','install/'])]
stamp=datetime.now(timezone.utc).timetuple()[:6]
