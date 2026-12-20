"""Compile isolated extensions, replay the four historical statements, audit kernel dependencies."""
import gzip
from rebuild import *
from relative14 import generate,dest
out=work/'added'
graph=work/'deps.tsv'
project=checker()

def names():
    roots={
       'theorem11':project.INPUTS,'corollary12':project.INPUTS,
       'theorem13':project.RIGIDITY,'theorem14':project.SELECTION,
       'theorem13_alternative':{'LiStaffa'},
       'theorem13_of_surface_widths':set(),'theorem13_of_liStaffa':set(),
       'Surfaces.Alternative.fixedMetric_on_patch':set(),
       'Surfaces.Alternative.exists_negative_vertical_wr':set(),
       'Surfaces.Alternative.smooth_completion_wr':set(),
       'Surfaces.Alternative.supportInclusion':set(),
       'Surfaces.Alternative.square_countable_exceptions':set(),
       'Optimization.ambient11':{'LiStaffa','Bonahon'},
       'Optimization.ambient12':{'LiStaffa','Bonahon'},
       'Optimization.relative11':{'Bonahon'},
       'Optimization.relative_oriented11':{'Bonahon'},
       'Optimization.conformal11':{'Bonahon'},
       'Optimization.conformal_dense':{'Bonahon'},
       'Optimization.conformal_nearby12':{'Bonahon'},
       'Optimization.conformal_exact12':{'Bonahon'},
       'Surfaces.Alternative.fixedMetric_on_patch_wr':set(),
       'Surfaces.Alternative.supportInclusion_wr':set(),
       'Surfaces.Alternative.smooth_positive_wr':set(),
       'Optimization.relative_individual':{'Bonahon'},
       'Optimization.select_individual':{'Bonahon'},
       'Surfaces.nearbyOrbitApproximation_leaf':{'Bonahon'},
       'Surfaces.fixedCurveCurrentSequence_leaf':{'Bonahon'},
    }
    for n in """closed_slice baire_slice relative_selected relative_rigidity relative_conjugate
    relativePeriodicApproximation projected_of_single_test Greedy.cumulative_of_single_test
    rigid_selected perturb_relative persistence Comparison.compare_limit Comparison.recover_projection
    Comparison.generic_closed_graph Comparison.recover_fiber Comparison.recover_fixed
    Comparison.normalized_lift Comparison.convex_joint Comparison.convex_fiber
    reverse_orbit reverse_in_oriented invariant_in_oriented convex_projected even_in_fiber
    oriented_distinct_subsequence CurrentLifts.convex in_oriented_of_matching fixed_oriented
    scalar_from_cumulative orient_cumulative
    wronskian_obstruction no_conjugate_of_nonvanishing support_wronskian
    generic_follow generic_follow_invariant generic_follow_surface
    reverse_not_on_orbit primitive_probability distinct_even
    EndpointData.transfer EndpointData.bilateral EndpointData.selection
    EndpointData.fixed EndpointData.all_even ray_in_core interior_core relative_oriented14
    metric_second_countable vary_ray const_scale rescale_returns exact_of_dense residual_exact
    Away.cutoff Away.lower_approx Away.eq_restrict_null Away.smooth_upper Away.upper
    Away.recover Away.equal Away.projection_null Away.area_null
    Away.ray_in_relative Away.select Away.fixed Away.all_even
    Away.exists_regular_off Away.perturb_relative_off Away.relativePeriodicApproximation_off
    Away.relative_dense_test_off Away.single_test Away.relative_selected_off
    Away.relative_rigidity_off Away.both_of_oriented Away.both
    Away.self_frozen Away.closed_frozen Away.baire_frozen Away.perturb_frozen
    Away.frozen_family Away.arc_null_hits Away.frozen11 Away.frozen_dense Away.frozen_nearby12
    Windows.open_cross Windows.boundary_null Windows.rate_limit Windows.strict_max
    Windows.rate_iff Windows.self_intersections_iff Windows.sym_rate Windows.before_haar
    Windows.mass_rectangles Windows.short_exists Windows.count_rate Windows.actual_iff
    Drift.normalize Drift.menu Drift.slow_clock Drift.update Drift.Clock.run Drift.all_constraints
    Drift.powers_feasible Drift.Tail.margin Drift.prefix_one Drift.simultaneous_list Drift.simultaneous
    Common.continuous_sampled Common.sampled_eq Common.dense_open_witness Common.scalar_set
    Common.Few.sparse Common.open_small Common.Sparse.small Common.avoid_Gδ Common.avoid_residual
    Common.isolated Common.countable_orbits Common.sparse_of_countable Common.sparse_of_some
    Common.some_of_primitive Common.dense_marks_Gδ Common.conjugate_probability Common.common_frozen
    Common.tail Common.powers Common.common_all Common.every_frozen Common.sparse_of_bounded_few
    Angular.energy Angular.Modes.energy_identity Angular.joint_unique""".split():
        roots['Optimization.'+n]=set()
    return {'Grassmannian.'+n:ext for n,ext in roots.items()}

def tau_basis():
    """Compile the three missing second countability modules locally under fresh imports.
    Keep license, original source references and declarations. No writes to packages.
    """
    prefix=work/'generated/Optimization/TauBasis'
    prefix.mkdir(parents=True,exist_ok=True)
    imports={}
    for name,orig in [
       ('Multilinear','TauCeti.Analysis.Normed.Module.Multilinear.SecondCountable'),
       ('Chart','TauCeti.Geometry.Manifold.ContMDiffMap.Chart.SecondCountable'),
       ('Section','TauCeti.Geometry.Manifold.VectorBundle.Section.SecondCountable')]:
        p=pkgs/'TauCeti'/Path(*orig.split('.')).with_suffix('.lean')
        body=p.read_text()
        for old,new in imports.items():
            body=body.replace('import '+old,'import '+new)
        (prefix/(name+'.lean')).write_text('-- Generated from '+orig+'\n'+body)
        imports[orig]='Optimization.TauBasis.'+name

def sources():
    generate()
    tau_basis()
    result={}
    for base in [home/'proofs',work/'generated']:
        for p in sorted((base/'Optimization').rglob('*.lean')):
            name='.'.join(p.relative_to(base).with_suffix('').parts)
            assert name not in result
            text=project.source_code(p.read_text())
            assert not re.search(r'\b(?:axiom|admit|native_decide|sorryAx|sorry|unsafe)\b',text),name
            deps=set(re.findall(r'\bimport\s+(?:all\s+)?(Optimization\.[\w.]+)',text))
            result[name]=(base,p,deps)
    return result

def build(s,jobs,resume):
    assert (logs/'modules.tsv').exists() and 'PASS 632' in (logs/'build.log').read_text()
    for line in (logs/'modules.tsv').read_text().splitlines()[1:]:
        name,_,sha=line.split('\t')
        rel=Path(*name.split('.'))
        assert digest((src/rel.with_suffix('.lean')).read_bytes())==sha,name
        assert (lib/rel.with_suffix('.olean')).exists(),name
    out.mkdir(parents=True,exist_ok=True)
    summ={}
    def module(name):
        base,p,deps=s[name]
        target=out/p.relative_to(base).with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True)
        stamp=target.with_suffix('.source')
        sha=digest(p.read_bytes())
        key=digest((' '.join([sha]+[summ[n]['key'] for n in sorted(deps)])).encode())
        result=dict(key=key,sha256=sha,lines=len(p.read_text().splitlines()),imports=sorted(deps),
                    file=str(p.relative_to(home)))
        if resume and target.exists() and stamp.exists() and stamp.read_text()==key:
            return result,'',True
        cmd=[str(lean),'-j1','-R',str(base),'-o',str(target),str(p.relative_to(base))]
        proc=subprocess.run(cmd,cwd=base,env=env(out),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if proc.returncode==0:stamp.write_text(key)
        return result,proc.stdout,proc.returncode==0
    running={}
    todo=list(s)
    with (logs/'extensions.log').open('w') as note,cf.ThreadPoolExecutor(max_workers=jobs) as pool:
        while todo or running:
            while len(running)<jobs:
                n=next((n for n in todo if s[n][2]<=summ.keys()),None)
                if n is None:break
                todo.remove(n)
                running[pool.submit(module,n)]=n
            assert running,'missing or circular dependency'
            for future in cf.wait(running,return_when=cf.FIRST_COMPLETED).done:
                n=running.pop(future)
                result,output,ok=future.result()
                if output:print(output,file=note,flush=True)
                if not ok:raise RuntimeError(n+'\n'+output[:2500])
                summ[n]=result
                print('PASS',n,file=note,flush=True)
                print(len(summ),n,flush=True)
    (logs/'extensions.json').write_text(json.dumps(summ,indent=2,sort_keys=True)+'\n')

def export(s):
    files=sorted(set(s)-{d for _,_,ds in s.values() for d in ds})
    cmd=(src/'tools/Graph.lean').read_text().replace('(' + chr(96)+'Grassmannian).isPrefixOf m',
           '(' + chr(96)+'Grassmannian).isPrefixOf m || ('+chr(96)+'Optimization).isPrefixOf m')
    cmd='\n'.join('import '+f for f in files)+'\n'+cmd
    cmd+='\n'+'\n'.join('#check @'+n+'\n#print axioms '+n for n in names())+'\n'
    (work/'ExtendedGraph.lean').write_text(cmd)
    for tag,path in [('statements',src/'tools/Statements.lean'),('axioms',work/'ExtendedGraph.lean')]:
        print('Checking',tag,flush=True)
        res=subprocess.run([lean,'-j1',str(path)],cwd=src,
              env=dict(env(out),GE_GRAPH=str(graph)),text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        (logs/(tag+'.log')).write_text(res.stdout)
        if res.returncode:raise RuntimeError(res.stdout[-2500:])
    with graph.open('rb') as inp, gzip.open(work/'deps.tsv.gz','wb') as g:
        for chunk in iter(lambda: inp.read(1024*1024),b''):g.write(chunk)
    stats=project.measure(work/'deps.tsv.gz')
    (logs/'original-audit.json').write_text(json.dumps(stats,indent=2,sort_keys=True)+'\n')

def audit():
    ids={}
    entries=[]
    axioms=set()
    extensions=set()
    with graph.open() as f:
        next(f)
        for x in f:
            i,name,owner,kind,_,_,_,_,t,v,st=x.rstrip('\n').split('\t')
            assert len(entries)==int(i)
            ids[name]=int(i)
            if kind=='axiom':axioms.add(int(i))
            if owner.startswith('Optimization.'):extensions.add(int(i))
            def parse(s):return set(map(int,filter(None,s.split(','))))
            entries.append((name,owner,kind,parse(t),parse(v)|parse(st)))
    assert not axioms & extensions
    direct={i for i,(_,_,_,t,v) in enumerate(entries) if ids['sorryAx'] in t|v}
    assert not direct & extensions
    def closure(root):
        todo=list(root)
        seen=set()
        while todo:
            i=todo.pop()
            if i in seen:continue
            seen.add(i)
            todo.extend(entries[i][3]|entries[i][4])
        return seen
    def stats(seen,ext):
        opened=sorted(entries[i][0] for i in seen&direct)
        ax=sorted(entries[i][0] for i in seen&axioms)
        assert set(opened)=={'Grassmannian.Surfaces.external'+e for e in ext},(opened,ext)
        assert set(ax)<=project.STANDARD|({'sorryAx'} if ext else set()),ax
        return dict(reachable=len(seen),extension_constants=len(extensions&seen),open=opened,axioms=ax)
    res={}
    targets=set(names())|{
      'Grassmannian.Surfaces.positiveJacobiSolutions','Grassmannian.Fundamental.three_times',
      'Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex',
      'Grassmannian.Surfaces.Alternative.smooth_completion',
      'Grassmannian.Jacobi.wronskian','Grassmannian.Surfaces.Alternative.support_oriented',
      'Grassmannian.Surfaces.liouvilleMemAdmissible'}
    table=['theorem\treaches (transitive, selected names only)\n']
    for name,ext in names().items():
        i=ids[name]
        assert entries[i][2]=='thm'
        stats(closure(entries[i][3]),set())
        reached=closure([i])
        res[name]=dict(module=entries[i][1],**stats(reached,ext))
        links=sorted(t for t in targets if t!=name and ids.get(t) in reached)
        table.extend(name+'\t'+t+'\n' for t in links)
        if name in {'Grassmannian.Optimization.'+n for n in ('support_wronskian','relative_rigidity','conformal11','Away.frozen11','Common.every_frozen','Common.common_frozen','Away.frozen_nearby12','conformal_exact12')}:
            assert 'Grassmannian.Jacobi.wronskian' in links
            assert 'Grassmannian.Surfaces.positiveJacobiSolutions' not in links
        print(name,','.join(sorted(ext)) or 'no admitted input')
    (logs/'proof-links.tsv').write_text(''.join(table))
    res['all_extensions']=stats(closure(extensions),{'LiStaffa','Bonahon'})
    (logs/'proof-audit.json').write_text(json.dumps(res,indent=2,sort_keys=True)+'\n')
    (logs/'check-summary.json').write_text(json.dumps(dict(graph_declarations=len(entries),
       named_targets=len(res)-1, extension_declarations=len(extensions),
       direct_admissions_in_extensions=len(direct&extensions),
       extension_axioms=len(axioms&extensions),reachable_admitted_inputs=res['all_extensions']['open'],
       warnings_in_extension_log=(logs/'extensions.log').read_text().count('warning:'),
       historical_replay='pass',transitive_audit='pass'),indent=2)+'\n')
    print('PASS',len(entries),'declarations checked,',len(res)-1,'named targets + all extensions')

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--jobs',type=int,default=2)
    ap.add_argument('--resume',action='store_true')
    args=ap.parse_args()
    mods=sources()
    build(mods,args.jobs,args.resume)
    export(mods)
    audit()

