'use strict';
const $=s=>document.querySelector(s),all=s=>Array.from(document.querySelectorAll(s));
const db=JSON.parse($('#dataset').textContent);
const node=(tag,str,cls)=>{const e=document.createElement(tag);if(str!=null)e.textContent=str;if(cls)e.className=cls;return e};
const button=(str,fn,cls)=>{const b=node('button',str,cls);b.addEventListener('click',fn);return b};
function fillOptions(select,options){select.replaceChildren(...options.map(([v,t])=>new Option(t,v)))}
const urlStore=new Map();
function localLink(d){if(!urlStore.has(d)){const j=d.indexOf(','),raw=atob(d.slice(j+1));const bytes=new Uint8Array(raw.length);for(let i=0;i<raw.length;i++)bytes[i]=raw.charCodeAt(i);urlStore.set(d,URL.createObjectURL(new Blob([bytes],{type:d.slice(5,d.indexOf(';'))})))}return urlStore.get(d)}
all('a[data-file]').forEach(a=>a.href=localLink(db.docs[a.dataset.file]));
const tabNames=['outline','compare','figures','tests'], modes=['page','tex'];
let current='10-1',artNo=15,mode='page',tab='outline',filtered=[];

const keystr=x=>x.normalize('NFKC').toLocaleLowerCase().replace(/[\s{}$\\_~^*·#–—.]/g,'');
function selectTab(name,scroll=true){
 tab=name;
 for(const k of tabNames)$('#'+k).hidden=tab!==k;
 for(const b of all('[data-tab]'))b.setAttribute('aria-pressed',String(b.dataset.tab===tab));
 if(tab==='compare')renderPair();
 if(tab==='figures')renderPlate();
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
$('#hero').src=db.art[6].img;
for(const b of all('[data-img]'))b.onclick=()=>openZoom($('#hero').src,'图 15　周期轨道与横截交点的延续');
for(const b of all('[data-tab]'))b.onclick=()=>selectTab(b.dataset.tab);
for(const b of all('[data-mode]'))b.onclick=()=>{mode=b.dataset.mode;renderPair()};
for(const b of all('[data-go]'))b.onclick=()=>focusPair(b.dataset.go,'all',false);
for(const b of all('[data-art]'))b.onclick=()=>{artNo=Number(b.dataset.art);selectTab('figures')};
fillOptions($('#unit'),[['all','第四节全部'],...db.heads.map(x=>[x.number,x.section+'　'+x.name])]);
for(const r of db.rows)r.search=keystr([r.name,r.old,r.new,r.reason,r.action,r.section,r.unit,r.old_source,r.new_source].join(' '));
function list(){
 const k=$('#kind').value,s=$('#unit').value,q=keystr($('#find').value);
 return db.rows.filter(r=>(s==='all'||s===r.unit)&&(k==='all'||(k==='focus'&&r.focus)||(k==='edit'&&r.action!=='保留')||(k==='move'&&['移出','前移','图位','重排','图文重排'].includes(r.action))||(k==='same'&&r.action==='保留'))&&(!q||r.search.includes(q)));
}
function compareSide(o,r){
 const key=o?'before':'after',pdf=o?'原稿':'定稿',code=o?r.old:r.new,group=r[key],u=o?r.oldSection:r.section;
 const col=node('div',null,'column'),bar=node('div',null,'bar');col.append(bar);
 bar.append(node('b',pdf),node('small',o?'cbf6b03':'4e4ae68'),node('span',code?u+'　源文件第 '+(o?r.old_lines:r.new_lines)+' 行':'新增过渡'));
 if(!code){col.append(node('div','原稿没有单独对应的段落。','empty'));return col}
 if(mode==='tex'){const lang=node('pre',code);lang.lang='en';col.append(node('div',o?r.old_source:r.new_source,'path'),lang);return col}
 const slices=node('div',null,'slices');col.append(slices);
 for(const [page,lo,hi] of group){
   const title=pdf+'　第 '+page+' 页',source=db.views[key][String(page)];
   const row=node('div',null,'folio');row.append(node('span','第 '+page+' 页'),button('整页 ↗',()=>openZoom(source,title)));
   const visual=button('',()=>openZoom(source,title),'paper'),photo=new Image();
   const margin=2.2,top=lo-margin,delta=hi-lo+margin*2;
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
 const related=({'11-2':['13-3'],'13-3':['11-2'],'14-22':['15-17'],'14-23':['15-17'],'14-24':['15-17'],'14-25':['15-17'],'15-17':['14-22','14-24','14-25'],'15-10':['15-11','15-12'],'15-11':['15-10','15-12'],'15-12':['15-10','15-11'],'13-9':['13-11'],'14-6':['14-9','14-22'],'14-18':['14-20']})[current]||[];
 related.forEach(k=>{$('#related').append(button('→ '+db.rows.find(x=>x.id===k).name,()=>focusPair(k)))});
 const art=db.art.find(a=>a.group===current);
 if(art)$('#related').append(button('图 '+art.n+' 矢量版 ↗',()=>{artNo=art.n;selectTab('figures')}));
 $('#pair').append(compareSide(true,r),compareSide(false,r));
 $('#tips').textContent=mode==='page'?'版面片段按原 PDF 取自相应页，可能含少量相邻上下文。点片段可看整页，精确边界请切换到 TeX。':'两栏均为对应 TeX 原文。跨节迁移显示原位置。用键盘左右方向键切换比较组。';
}
const nextStep=d=>{const i=filtered.findIndex(x=>x.id===current)+d;if(!filtered[i])return;current=filtered[i].id;renderPair();window.scrollTo(0,0)};
$('#prev').onclick=()=>nextStep(-1);$('#next').onclick=()=>nextStep(1);
$('#jump').onchange=()=>{current=$('#jump').value;renderPair()};
for(const s of ['#kind','#unit'])$(s).onchange=()=>{current='';renderPair()};
$('#find').oninput=()=>{current='';renderPair()};
$('#reset').onclick=()=>focusPair('10-1');
for(const a of db.art){const b=button('图 '+a.n,()=>{artNo=a.n;renderPlate()});b.dataset.n=String(a.n);$('#strip').append(b)}
function renderPlate(){
 const a=db.art.find(a=>a.n===artNo);
 for(const b of all('#strip button'))b.setAttribute('aria-pressed',String(Number(b.dataset.n)===a.n));
 const title='图 '+a.n+'　'+a.name;
 const picture=button('',()=>openZoom(a.img,title),'showphoto');const im=new Image();im.alt=title;im.src=a.img;picture.append(im);$('#artPicture').replaceChildren(picture);
 const actions=node('div',null,'row'),save=node('a','矢量 PDF ↓');save.href=localLink(a.pdf);save.download='figure-'+a.n+'.pdf';
 actions.append(button('对照正文　→',()=>focusPair(a.group,'all',false),'primary'),save);
 $('#artText').replaceChildren(node('div','原稿第 '+a.old+' 页　→　定稿第 '+a.page+' 页','label'),node('h2',a.name),node('p',a.text),node('small',a.label),actions);
}
document.addEventListener('keydown',e=>{
 if($('#zoom').open||e.altKey||e.ctrlKey||e.metaKey||/INPUT|SELECT|TEXTAREA/.test(e.target.tagName))return;
 let d=e.key==='ArrowLeft'?-1:e.key==='ArrowRight'?1:0;if(!d)return;
 if(tab==='compare'){e.preventDefault();nextStep(d)}
 if(tab==='figures'){artNo=Math.max(9,Math.min(15,artNo+d));renderPlate()}
});
selectTab('outline',false);

