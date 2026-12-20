"""Generate only the statements/proofs that must change when passing to the leafwise core.
Inputs are the 00-baseline sources. Generated files go to .work/generated under new
module and declaration names. No original is edited or shadowed on the Lean path.
"""
from rebuild import home, src, work
import re,difflib

dest=work/'generated/Optimization/Rel14'
base=src/'Grassmannian/Paper/Theorem_1_4'
L='Lemma_6_1/'
P='Proposition_6_2/'
# Ranges are inclusive. All omitted helpers are imported from the original
# module. The frozen SHA is checked by rebuild.extract().
ranges={
 'Trace':(L+'Trace',[(1,25),(54,101)],[]),
 'Representatives':(L+'Proof',[(1,35),(106,106),(131,131),(211,268),(279,279)],['Trace']),
 'Length':(L+'MarkedLength',[(1,24),(51,57),(76,77),(121,194)],['Representatives']),
 'Variation':(P+'ConformalLengthVariation',[(1,27),(64,130)],['Length']),
 'Log':(P+'ConformalLogComparison',[(1,37),(210,278)],[]),
 'Uniform':(P+'UniformLengthConvergence',[(1,35),(204,298)],['Log']),
 'Penalty':(P+'PenaltyMaximizers',[(1,36),(212,313)],['Uniform']),
 'Moments':(P+'SimultaneousMoments',[(1,39),(310,408)],['Variation','Penalty']),
 'Diagonal':(P+'DiagonalSelection',[(1,43),(86,106),(330,440),(454,550)],['Moments']),
 'Limit':(P+'DiagonalMeasureLimit',[(1,44),(461,587)],['Euler']),
 'Currents':(P+'FixedCurveCurrentSequence',[(1,45),(1086,1184)],[]),
 'Nearby':(P+'Proof',[(1,33),(190,242)],['Currents','Limit','Diagonal']),
 'Nonflat':('NonflatMetricInNeighborhood',[(1,21),(125,170)],[]),
 'Euler':('NonnegativeEuler',[(1,43)],['Nonflat']),
}
names="""trace_subset eventually_bounded_period representatives_eq tendsto_representatives
hasDerivAt_markedPeriod hasDerivAt_markedLength conformalLengthVariation conformalLogComparison
uniformLengthConvergence penaltyMaximizers simultaneousMoments exists_antitone_open_basis_interior
exists_conformal_ball_in_open diagonalSelection_stage diagonalSelection cluster_eq_unnormalizedLiouville
diagonalMeasureLimit fixedCurveCurrentSequence nearbyOrbitApproximation
existsNonflatMetricInNeighborhood emptyInteriorOfNonnegativeEuler""".split()
def replace(text,a,b):
    assert a in text,a
    return text.replace(a,b)
def make(name):
    mod,spans,deps=ranges[name]
    lines=(base/(mod+'.lean')).read_text().splitlines()
    text='\n\n'.join('\n'.join(lines[a-1:b]) for a,b in spans)+'\n'
    text=replace(text,'module\n\n','module\n\npublic import Optimization.Core\n'+
            ''.join('public import Optimization.Rel14.'+d+'\n' for d in deps)+
            'import all Grassmannian.Paper.Theorem_1_4.'+mod.replace('/','.')+'\n')
    text=replace(text,'public noncomputable section','public noncomputable section\nopen Grassmannian.Optimization')
    for n in names:
        text=re.sub(r'\b'+n+r'\b',n+'_leaf',text)
    text=re.sub(r'\binterior (?=N\b|\{[kg] (?:[:|]))','Core ',text)
    text=text.replace('interior_subset','core_subset')
    if name=='Currents':text=replace(text,'deck_preserves_diskRatio','KleinCover.deck_preserves_diskRatio')
    if name=='Trace':
        a=text.index('    apply (g.continuous_conformal_ray')
        b=text.index('  obtain ⟨s,hs',a)
        text=text[:a]+'''    have hk := (g.continuous_conformal_ray f).tendsto 0
    rw [zero_smul,conformal_zero] at hk
    exact core_of_tendsto hg hk (Eventually.of_forall fun t ↦ ⟨t • f,rfl⟩)
'''+text[b:]
    if name=='Representatives':
        text=replace(text,'theorem eventually_bounded_period_leaf (hg : g ∈ Core N)',
           'theorem eventually_bounded_period_leaf (hn : ∀ᶠ i in l, (k i).noConjugatePoints)')
        text=replace(text,'hk.eventually (mem_interior_iff_mem_nhds.mp hg)','hn')
        text=replace(text,'(hk : Tendsto k l (𝓝 g)) {γ','(hk : Tendsto k l (𝓝 g)) (hn : ∀ᶠ i in l, (k i).noConjugatePoints)\n    {γ')
        text=replace(text,'eventually_bounded_period_leaf hg hk','eventually_bounded_period_leaf hn hk')
    if name=='Length':
        text=replace(text,'  obtain ⟨hT, hμ⟩ := tendsto_representatives_leaf g hd hg hk hγ hβ',
          '''  have hn : ∀ᶠ s in 𝓝 (0 : ℝ), (k s).noConjugatePoints :=
    core_of_tendsto hg hk (Eventually.of_forall fun s ↦ ⟨s • f,rfl⟩)
  obtain ⟨hT, hμ⟩ := tendsto_representatives_leaf g hd hg hk hn hγ hβ''')
        text=replace(text,'hk.eventually (isOpen_interior.eventually_mem hg)','hn')
        text=replace(text,'(core_subset hk\')','hk\'')
    if name=='Variation':
        text=replace(text,'hk.eventually (isOpen_interior.eventually_mem ht)',
           'core_of_tendsto ht hk (Eventually.of_forall fun s ↦ ⟨s • f i,rfl⟩)')
        text=replace(text,'(core_subset hs)','hs')
    if name=='Nonflat':
        text=replace(text,'h ∈ U ∧ ∃ x','h ∈ U ∧ h ∈ Slice g ∧ ∃ x')
        text=replace(text,'⟨ray t, htU, z,','⟨ray t, htU, ⟨t • f,(hRay t).symm⟩, z,')
    if name=='Euler':
        text=replace(text,'⟨h, hh, x, hx⟩','⟨h, hh, hs, x, hx⟩')
        text=replace(text,'(isOpen_interior.mem_nhds hg)','(core_near hg)')
        text=replace(text,'(core_subset hh)','(core_subset (hh hs))')
    if name=='Diagonal':text=diagonal(text)
    if name=='Nearby':text=nearby(text)
    return text

def diagonal(t):
    t=replace(t,'(∀ m : ℕ, IsOpen (U m))','(∀ m : ℕ, ∀ᶠ k in 𝓝 g, k ∈ Slice g → k ∈ U m)')
    t=replace(t,'U m ⊆ Core {k : SmoothMetric B M | NoConjugatePoints k}',
        'U m ⊆ Core {k : SmoothMetric B M | NoConjugatePoints k} ∩ Slice g')
    t=replace(t,'let U : ℕ → Set (SmoothMetric B M) := fun m ↦ interior (V m) ∩ O',
        'let U : ℕ → Set (SmoothMetric B M) := fun m ↦ interior (V m) ∩ (O ∩ Slice g)')
    t=replace(t,'inter_subset_inter_left O','inter_subset_inter_left (O ∩ Slice g)')
    t=replace(t,'fun m ↦ isOpen_interior.inter isOpen_interior,',
        '''fun m ↦ ?_,''')
    t=replace(t,'(hV_basis.mem_of_mem trivial), hg⟩','(hV_basis.mem_of_mem trivial), hg, mem_slice g⟩')
    t=replace(t,'  rw [hV_basis.tendsto_right_iff]',
        '''  · filter_upwards [core_near hg, isOpen_interior.mem_nhds
      (mem_interior_iff_mem_nhds.mpr (hV_basis.mem_of_mem (i := m) trivial))] with k hk hv
    exact fun hs ↦ ⟨hv, hk hs, hs⟩
  rw [hV_basis.tendsto_right_iff]''')
    t=replace(t,'core_subset (hh k).1','interior_subset (hh k).1')
    t=replace(t,'(hUo : IsOpen U) (hgU : g ∈ U)',
        '(hUo : ∀ᶠ k in 𝓝 g, k ∈ Slice g → k ∈ U) (_hgU : g ∈ U)')
    a=t.index('  have h0U :')
    b=t.index('  refine ⟨r / 2,',a)
    t=t[:a]+'''  have hc := hcont.tendsto 0
  rw [show conformalFamily g f (fun i ↦ (0 : EuclideanSpace ℝ (Fin m)) i) = g by
    simp [conformalFamily]] at hc
  have hv : ∀ᶠ t : EuclideanSpace ℝ (Fin m) in 𝓝 0, conformalFamily g f (fun i ↦ t i) ∈ U :=
    (hc.eventually hUo).mono fun t ht ↦ ht ⟨_,rfl⟩
  obtain ⟨r,hr,hrU⟩ := Metric.mem_nhds_iff.mp hv
'''+t[b:]
    t=replace(t,'IsOpen U → g ∈ U →','(∀ᶠ k in 𝓝 g, k ∈ Slice g → k ∈ U) → g ∈ U →')
    t=replace(t,'(∀ m : ℕ, h m ∈ Core {k : SmoothMetric B M | NoConjugatePoints k}) ∧',
        '(∀ m : ℕ, h m ∈ Core {k : SmoothMetric B M | NoConjugatePoints k}) ∧\n            (∀ m : ℕ, h m ∈ Slice g) ∧')
    t=replace(t,'(hUO m) φ hφ0','(fun _ hx ↦ (hUO m hx).1) φ hφ0')
    t=replace(t,'fun m ↦ hUO m (hhmU m (i m)), hU_lim',
        'fun m ↦ (hUO m (hhmU m (i m))).1, fun m ↦ (hUO m (hhmU m (i m))).2,\n    hU_lim')
    t=replace(t,'core_subset (hUO m (hhmU m (i m)))','core_subset (hUO m (hhmU m (i m))).1')
    return t

def nearby(t):
    t=replace(t,'Tendsto h atTop (𝓝 g) ∧','Tendsto h atTop (𝓝 g) ∧ (∀ n, (h n).val ∈ Slice g.val) ∧')
    t=replace(t,'hh_int, hh_lim','hh_int, hslice, hh_lim')
    t=replace(t,'tendsto_subtype_rng.mpr hh_lim, ?_','tendsto_subtype_rng.mpr hh_lim, hslice, ?_')
    return t

def generate():
    dest.mkdir(parents=True,exist_ok=True)
    changes=[]
    for n in ranges:
        module,spans,_=ranges[n]
        original=(base/(module+'.lean')).read_text().splitlines()
        sliced='\n\n'.join('\n'.join(original[a-1:b]) for a,b in spans)+'\n'
        modified=make(n)
        (dest/(n+'.lean')).write_text(modified)
        changes.extend(difflib.unified_diff(sliced.splitlines(True),modified.splitlines(True),
             'selected/'+module+'.lean','Optimization/Rel14/'+n+'.lean',n=2))
    (home/'logs'/'relative14.diff').write_text(''.join(changes))
if __name__=='__main__':generate()

