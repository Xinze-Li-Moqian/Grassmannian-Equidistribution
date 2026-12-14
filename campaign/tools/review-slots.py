import json,glob,re,os
ev=[json.loads(l) for l in open('campaign/events.jsonl') if l.strip()]
launched={};ended=set()
for e in ev:
    if e.get('role')!='reviewer' or not e.get('dispatch'): continue
    if e['kind']=='lifecycle' and e['summary'].startswith('launched'): launched[e['dispatch']]=e
    if e.get('ended') or e['kind'] in ('completion',): ended.add(e['dispatch'])
for e in ev:
    if e['kind']=='completion' and e.get('dispatch'): ended.add(e['dispatch'])
running=[(d,e['summary'][9:70],e.get('agent')) for d,e in launched.items() if d not in ended]
print('running',len(running))
for r in running: print('  ',*r)
# formalized nodes lacking an acceptance pass after their last fail = waiting acceptance reviews
wait=[]
for f in glob.glob('blueprint/nodes/*.md'):
    t=open(f).read(); m=re.search(r'^status: (\S+)',t,re.M)
    if not m or m.group(1)!='formalized': continue
    if re.search(r'^kind: definition',t,re.M): continue
    log=[l for l in t.split('\n') if 'scope: acceptance' in l]
    if not log or 'verdict: fail' in log[-1]: wait.append(os.path.basename(f)[:-3])
print('formalized without acceptance PASS',len(wait),' '.join(sorted(wait)))
la=os.getloadavg()[2]; cap=6 if la<10 else (4 if la<=12 else 2)
print('load15 %.2f cap %d'%(la,cap))
