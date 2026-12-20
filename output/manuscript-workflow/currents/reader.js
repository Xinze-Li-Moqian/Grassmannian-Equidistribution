'use strict';
const $=s=>document.querySelector(s),all=s=>Array.from(document.querySelectorAll(s));
const db=JSON.parse($('#dataset').textContent);
const node=(tag,str,cls)=>{const e=document.createElement(tag);if(str!=null)e.textContent=str;if(cls)e.className=cls;return e};
const button=(str,fn,cls)=>{const b=node('button',str,cls);b.addEventListener('click',fn);return b};
function fillOptions(select,options){select.replaceChildren(...options.map(([v,t])=>new Option(t,v)))}
const urlStore=new Map();
function localLink(d){if(!urlStore.has(d)){const j=d.indexOf(','),raw=atob(d.slice(j+1));const bytes=new Uint8Array(raw.length);for(let i=0;i<raw.length;i++)bytes[i]=raw.charCodeAt(i);urlStore.set(d,URL.createObjectURL(new Blob([bytes],{type:d.slice(5,d.indexOf(';'))})))}return urlStore.get(d)}
all('a[data-file]').forEach(a=>a.href=localLink(db.docs[a.dataset.file]));
const tabNames=['outline','compare','symbols','tests'], modes=['page','tex'];
let current='11',mode='page',tab='outline',filtered=[];

const keystr=x=>x.normalize('NFKC').toLocaleLowerCase().replace(/[\s{}$\\_~^*·#–—.]/g,'');
function selectTab(name,scroll=true){
 tab=name;
 for(const k of tabNames)$('#'+k).hidden=tab!==k;
 for(const b of all('[data-tab]'))b.setAttribute('aria-pressed',String(b.dataset.tab===tab));
 if(tab==='compare')renderPair();

 if(scroll)window.scrollTo(0,0);
}
function openZoom(src,title){
 const z=$('#zoom'),t=$('#zoomed');t.src=src;t.alt=title;t.classList.remove('actual');
 $('#zscale').textContent='放大';$('#ztitle').textContent=title;z.showModal();
 $('.pan').scrollTo(0,0)
}
$('#zclose').onclick=()=>$('#zoom').close();
$('#zscale').onclick=()=>{$('#zscale').textContent=$('#zoomed').classList.toggle('actual')?'适应宽度':'放大';$('.pan').scrollTo(0,0)};
$('#zoomed').onclick=()=>$('#zscale').click();
$('#zoom').onclick=e=>{if(e.target===$('#zoom'))$('#zoom').close()};
$('#zoom').onclose=()=>{$('#zoomed').removeAttribute('src')};
function focusPair(id,section='all',keepMode=true){
 $('#unit').value=section;$('#kind').value='all';$('#find').value='';
 if(!keepMode)mode='page';current=id;selectTab('compare');
}
for(const h of db.heads){
 const b=button('',()=>focusPair(db.rows.find(r=>r.unit===h.number).id,h.number,false),'ch');
 b.append(node('span',h.section,'kicker'),node('b',h.name),node('span',h.change),node('span','第 '+h.pages+' 页　→'));$('#chapters').append(b);
}
$('#hero').src=db.hero;
for(const b of all('[data-img]'))b.onclick=()=>openZoom($('#hero').src,'图 16　理想端点与交错线对');
for(const b of all('[data-tab]'))b.onclick=()=>selectTab(b.dataset.tab);
for(const b of all('[data-mode]'))b.onclick=()=>{mode=b.dataset.mode;renderPair()};
for(const b of all('[data-go]'))b.onclick=()=>focusPair(b.dataset.go,'all',false);
fillOptions($('#unit'),[['all','全部小节'],...db.heads.map(x=>[x.number,x.section+'　'+x.name])]);
for(const r of db.rows)r.search=keystr([r.name,r.old,r.new,r.reason,r.action,r.section,r.unit,r.old_source,r.new_source,r.keywords].join(' '));
function list(){
 const k=$('#kind').value,s=$('#unit').value,q=keystr($('#find').value);
 return db.rows.filter(r=>(s==='all'||s===r.unit)&&(k==='all'||r.topics.includes(k))&&(!q||r.search.includes(q)));
}
function compareSide(o,r){
 const key=o?'before':'after',pdf=o?'原稿':'定稿',code=o?r.old:r.new,group=r[key],u=o?r.oldSection:r.section;
 const col=node('div',null,'column'),bar=node('div',null,'bar');col.append(bar);
 bar.append(node('b',pdf+(o&&r.shared?' · 原段摘录':'')),node('small',o?'4e4ae68':'0da7531'),node('span',code?u+'　源文件第 '+(o?r.old_lines:r.new_lines)+' 行':'新增过渡'));
 if(!code){col.append(node('div','原稿没有单独对应的段落。','empty'));return col}
 if(mode==='tex'){const lang=node('pre',code);lang.lang='en';col.append(node('div',o?r.old_source:r.new_source,'path'),lang);return col}
 const slices=node('div',null,'slices');col.append(slices);
 for(const [page,lo,hi] of group){
   const title=pdf+'　第 '+page+' 页',source=db.views[key][String(page)];
   const row=node('div',null,'folio');row.append(node('span','第 '+page+' 页'),button('整页 ↗',()=>openZoom(source,title)));
   const visual=button('',()=>openZoom(source,title),'paper'),photo=new Image();
   const margin=1.25,top=lo-margin,delta=hi-lo+margin*2;
   visual.setAttribute('aria-label','放大'+title);visual.style.aspectRatio='488 / '+delta;
   photo.src=source;photo.alt=title+'，'+r.name;photo.style.top=-(100*top/delta)+'%';visual.append(photo);
   slices.append(row,visual);
 }
 return col;
}
function renderPair(){
 filtered=list();const n=filtered.length;
 let pos=filtered.findIndex(x=>x.id===current);
 if(pos<0&&n)pos=0;
 for(const b of all('[data-mode]'))b.setAttribute('aria-pressed',String(mode===b.dataset.mode));
 $('#prev').disabled=pos<=0;$('#next').disabled=pos<0||pos>=n-1;
 $('#counter').textContent=String(pos+1)+' / '+n;
 $('#related').replaceChildren();$('#pair').replaceChildren();$('#tips').textContent='';
 fillOptions($('#jump'),filtered.map((x,i)=>[x.id,String(i+1).padStart(2,'0')+'　'+x.section+'　'+x.name+'　·　'+x.action]));
 $('#jump').disabled=!n;
 if(!n){$('#pairtitle').textContent='没有匹配的段落';$('#why').textContent='请尝试缩短关键词，或清除筛选。';return}
 const r=filtered[pos];current=r.id;$('#jump').value=current;
 $('#pairtitle').textContent=r.section+'　'+r.name;
 $('#why').replaceChildren(node('b',r.action,'tag'),document.createTextNode(r.reason));
 const related=r.related;
 related.forEach(k=>{$('#related').append(button('→ '+db.rows.find(x=>x.id===k).name,()=>focusPair(k)))});
 $('#pair').append(compareSide(true,r),compareSide(false,r));
 $('#tips').textContent=mode==='page'?'版面片段按原 PDF 取自相应页，可能含少量相邻上下文。点片段可看整页，精确边界请切换到 TeX。':'两栏均为对应 TeX 原文。原段拆写时，左栏保留原文上下文。用键盘左右方向键切换比较组。';
}
const nextStep=d=>{const i=filtered.findIndex(x=>x.id===current)+d;if(!filtered[i])return;current=filtered[i].id;renderPair();window.scrollTo(0,0)};
$('#prev').onclick=()=>nextStep(-1);$('#next').onclick=()=>nextStep(1);
$('#jump').onchange=()=>{current=$('#jump').value;renderPair()};
for(const s of ['#kind','#unit'])$(s).onchange=()=>{current='';renderPair()};
$('#find').oninput=()=>{current='';renderPair()};
$('#reset').onclick=()=>focusPair('1');
document.addEventListener('keydown',e=>{
 if($('#zoom').open||e.altKey||e.ctrlKey||e.metaKey||/INPUT|SELECT|TEXTAREA/.test(e.target.tagName))return;
 let d=e.key==='ArrowLeft'?-1:e.key==='ArrowRight'?1:0;if(!d)return;
 if(tab==='compare'){e.preventDefault();nextStep(d)}
});
selectTab('outline',false);

