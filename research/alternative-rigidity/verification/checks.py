"""Additional reproducible checks against the current build. Run under formalization/."""
from pathlib import Path
import os,sys,subprocess,hashlib,datetime,json,re,time
V=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve()
out.mkdir(parents=True,exist_ok=True)
names=['NoWidth','CheckAlternative','LocalIntegralAudit','GeodesicSourceTranslation','RegularityClosure',
       'Additional','FourierAudit','OldAnalytic','WidthSourceTranslation','ScalarCriticalValues',
       'GeodesicSegmentsClosure','OpenReturnsClosure','CriticalAudit','CriticalTestAudit',
       'MarkedBlocks','MarkedSequence','marked-generic','Downstream','StatementAudit','DistributionAudit','LowModeAudit','Replay']
run=sys.argv[2:] or names
env=dict(os.environ,LEAN_NUM_THREADS='2')
status=out/'extra.json'
data=json.loads(status.read_text()) if status.exists() else {}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for n in run:
    if n not in names:raise ValueError(n)
    if n=='marked-generic':
        p=V/'verify-marked-generic.sh'
        cmd=['sh',str(p)]
    else:
        p=V/(n+'.lean')
        if not p.is_file():p=V/'notes'/(n+'.lean')
        cmd=['lake','env','lean','-j2',str(p)]
    print('Running',n,flush=True)
    log=out/(n+'.log')
    start=time.monotonic()
    with log.open('w') as h:r=subprocess.run(cmd,stdout=h,stderr=subprocess.STDOUT,env=env)
    s=log.read_text()
    ax=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",s)
    reported={x:sorted(re.findall(r'[a-zA-Z0-9_.]+',v)) for x,v in ax}
    ok=r.returncode==0
    if n=='Replay':ok=ok and 'PASS.' in s
    if n=='NoWidth':ok=ok and len(ax)==73 and 'sorryAx' not in s
    if n=='Downstream':ok=ok and s.count('PASS.')==2
    if n=='CheckAlternative':ok=ok and 'identical types, 15 parameters, 2 universes' in s and 'verified base premise' in s
    if n=='marked-generic':ok=ok and len(ax)==7 and 'sorryAx' not in s
    if n=='DistributionAudit':ok=ok and len(ax)==16 and 'sorryAx' not in s
    if n=='LowModeAudit':ok=ok and len(ax)==10 and 'sorryAx' not in s and 'PASS. Same low-mode' in s
    if n=='StatementAudit':ok=ok and len(ax)==5 and 'sorryAx' not in s
    if n=='LocalIntegralAudit':ok=ok and 'static external modules: #[]' in s
    warnings=[l for l in s.splitlines() if 'warning:' in l]
    data[n]=dict(command=cmd,source=sha(p),log=sha(log),returncode=r.returncode,sec=round(time.monotonic()-start,2),
                 warnings=warnings,ok=ok,axioms=reported)
    status.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n')
    print(n,ok,'#print',len(ax),'warnings',len(warnings),flush=True)
    if not ok:print(s[-1200:],flush=True)
bad=[k for k in run if not data[k]['ok']]
if bad:raise RuntimeError(bad)
print('PASS.',len(run),'additional checks.',flush=True)
