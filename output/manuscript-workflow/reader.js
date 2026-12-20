'use strict';
const $=s=>document.querySelector(s);
const d=JSON.parse($('#data').textContent), pdf=JSON.parse($('#pdf').textContent);
const docs={}, work=$('#work'), summary=$('#summary');
const html=s=>String(s??'').replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;').replaceAll("'",'&#39;');
const field=(id,label,options)=>'<select aria-label="'+label+'" id="'+id+'">'+options.map(([s,t])=>'<option value="'+html(s)+'">'+html(t)+'</option>').join('')+'</select>';
const search=hint=>'<input id="query" type="search" autocomplete="off" spellcheck="false" aria-label="'+hint+'" placeholder="'+hint+'">';
const chk=(id,label)=>'<label><input type="checkbox" id="'+id+'"> '+label+'</label>';
const route=(to,title,kind='textbutton')=>'<button class="'+kind+'" data-goto="'+html(to)+'">'+html(title)+'</button>';
const paper=(v,n,s)=>'<button class="textbutton" data-pdf="'+v+'" data-page="'+n+'">'+html(s)+'</button>';
const cite=t=>html(t).replace(/\[([^\]]+)\]\((https:\/\/[^\s)]+)\)/g,'<a href="$2" target="_blank" rel="noreferrer noopener">$1</a>');
function openPdf(k,page){
 if(!Object.hasOwn(pdf,k)||!Number.isInteger(Number(page))||Number(page)<1||Number(page)>(k==='new'?41:40))return;
 if(!docs[k]){
  const bytes=Uint8Array.from(atob(pdf[k]),c=>c.charCodeAt(0));
  docs[k]=URL.createObjectURL(new Blob([bytes],{type:'application/pdf'}));
 }
 const link=document.createElement('a');
 link.href=docs[k]+'#page='+page;
 link.target='_blank';link.rel='noopener noreferrer';
 document.body.appendChild(link);link.click();link.remove();
}
function activate(id){
 if(location.hash.slice(1)===id)mount();
 else location.hash=id;
}
document.addEventListener('click',e=>{
 const g=e.target.closest('[data-goto]'), p=e.target.closest('[data-pdf]');
 if(g){e.preventDefault();activate(g.dataset.goto);}
 else if(p){e.preventDefault();openPdf(p.dataset.pdf,p.dataset.page);}
 else if(e.target.matches('nav a,.brand,.bottom a')&&e.target.hash===location.hash)window.scrollTo(0,0);
});
const controls='<section id="context"></section><div id="count" role="status" aria-live="polite"></div><div id="results"></div>';
function feedback(total,type,output){
 $('#count').textContent='共 '+total+' '+type;
 $('#results').innerHTML=output||'<div class="panel center">没有符合条件的记录。 <button id="clear">清除筛选</button></div>';
 const clear=$('#clear');if(clear)clear.addEventListener('click',()=>mount());
}
function frame(h,msg,inputs){
 work.innerHTML='<h1>'+h+'</h1><p class="soft">'+msg+'</p><div class="bar">'+inputs+'</div>'+controls;
}
function match(s,kw){return !kw||s.replace(/\s+/g,' ').toLowerCase().includes(kw)}
function term(){return $('#query').value.trim().replace(/\s+/g,' ').toLowerCase()}
function onInputs(update){
 $('#query').addEventListener('input',update);
 document.querySelectorAll('.bar input[type=checkbox]').forEach(el=>el.addEventListener('change',update));
}
let lastUnit='U019';
function compare(id){
 const idx=d.units.findIndex(x=>x.id===id);
 if(idx>=0)lastUnit=id;
 const u=d.units[idx];
 const choices=[['all','全文 · 摘要及全部正文'],...d.units.map(x=>[x.id,x.id==='abstract'?'摘要':x.id+'　§'+x.place+'　'+x.short])];
 frame('逐段对照','原稿 a6b36f1 与定稿 8296035。按空行分块，行号指两版 TeX。“保留”指保留论证，文字差异另标。选择全文可跨单元检索。',field('unit','单元',choices)+search('查英文、TeX、标签或取舍理由')+chk('changed','只看有差异')+chk('plain','隐藏着色'));
 $('#unit').value=u?id:'all';
 $('#unit').onchange=e=>activate(e.target.value);
 if(u){
  const prev=idx?route(d.units[idx-1].id,'← 上一单元'):'';
  const next=idx<d.units.length-1?route(d.units[idx+1].id,'下一单元 →'):'';
  const figures=d.assets.filter(a=>a.unit===id).map(a=>route(a.id,a.id+' '+(a.number?'图 '+a.number:a.status==='candidate'?'候选':'嵌入图'))).join('　');
  $('#context').innerHTML='<section class="panel"><div class="row"><span class="kicker">'+html(id==='abstract'?'摘要':id+'　·　'+u.title)+'</span><span>'+prev+'　'+next+'</span></div><h2>'+html(u.task)+'</h2><p>'+html(u.result)+'</p><p class="explain">'+paper('old',u.old_page,'原稿第 '+u.old_page+' 页')+'　'+paper('new',u.final_pages.split('–')[0],'定稿第 '+u.final_pages+' 页')+'　'+figures+'</p><details><summary>数学核查与文件位置</summary><p>'+html(u.review)+'</p><p class="path">原稿　'+html(u.baseline_source)+'<br>定稿　'+html(u.source)+'</p></details>'+(u.open_issues?'<p class="explain">'+html(u.open_issues)+'</p>':'')+'</section>';
 }else{
  $('#context').innerHTML='<p class="explain">正文 274 块，另列摘要 1 块。121 块逐字保留，25 块只调整空白、输入路径、定位或分页命令。其余 128 块包括拆分和合并。图源不重复展开。</p>';
 }
 function update(){
  const kw=term(), reduced=$('#changed').checked,plain=$('#plain').checked;
  const rows=d.paras.filter(v=>(!u||v.unit===id)&&(!reduced||v.comparison==='有差异')&&match(v.plain,kw));
  const show=t=>plain?t.replace(/<\/?mark>/g,''):t;
  let entries='';
  for(const v of rows){
   const z=d.units.find(x=>x.id===v.unit);
   let item='<div class="row"><strong>'+(!u?route(v.unit,v.unit==='abstract'?'摘要':v.unit):'')+'　'+html(v.judgment)+'</strong><span>第 '+v.new_paragraph+' 块</span><span>'+html(v.comparison)+'</span><span>'+html(v.mapping)+'</span></div><p>'+html(v.reason)+'</p>';
   if(v.comparison==='逐字'){
    item+='<p class="path">原稿 '+html(v.old_lines)+' 行　·　定稿 '+html(v.new_lines)+' 行</p><pre lang="en">'+v.right+'</pre>';
   }else{
    item+='<div class="cols"><div><div class="coltitle"><strong>原稿 · '+html(v.old_lines)+' 行</strong><span class="path">'+html(v.old_source.split('/').pop())+'</span></div><pre lang="en">'+show(v.left)+'</pre></div><div><div class="coltitle"><strong>定稿 · '+html(v.new_lines)+' 行</strong><span class="path">'+html(v.new_source.split('/').pop())+'</span></div><pre lang="en">'+show(v.right)+'</pre></div></div>';
   }
   entries+='<article class="block'+(v.comparison==='逐字'?' same':'')+'" id="block-'+z.id+'-'+v.new_paragraph+'">'+item+'</article>';
  }
  feedback(rows.length,'块。橙色为原稿差异，绿色为定稿差异。重复使用或合并的原段不作逐词着色。',entries);
 }
 onInputs(update);update();
}
function anchors(){
 frame('编号与标签','114 个旧标签全部保留，增补 13 个。原有两组别名共用目标。点击编号查看所在 PDF 页。',search('查标签、编号、文件或调用单元')+field('filter','变化类型',[['','所有状态'],['新增','新增'],['顺延','顺延'],['保留','保留']]));
 function update(){
  const kw=term(),status=$('#filter').value;
  const found=d.labels.filter(l=>(!status||status===l.change)&&match(Object.values(l).join(' '),kw));
  let text='<div class="panel"><table class="gridtable"><thead><tr><th>归属</th><th>标签及定稿行号</th><th>变化</th><th>原编号</th><th>定稿编号</th></tr></thead><tbody>';
  for(const l of found){
   const u=d.units.find(v=>v.id===l.owner||v.anchor===l.label);
   const id=u?route(u.id,u.id):'§'+html(l.number);
   text+='<tr><td>'+id+'</td><td>'+html(l.label)+' · '+l.line+'<details><summary>引用位置</summary><p class="path">'+html(l.tex)+'<br>'+html(l.callers||'无直接调用')+'</p></details></td><td>'+html(l.change)+'</td><td>'+(l.legacy?paper('old',l.oldpage,l.legacy):'—')+'</td><td>'+paper('new',l.page,l.number)+'<br>第 '+l.page+' 页</td></tr>';
  }
  feedback(found.length,'个标签',found.length?text+'</tbody></table></div>':'');
 }
 $('#filter').onchange=update;onInputs(update);update();
}
function figures(id){
 frame('图件与候选预览','19 幅编号图和 3 个嵌入图式由各自的正文源文件调用。A018 与 A024 的本地预览没有放入正式论文。',search('查图号、图件号、标签或核对要点')+field('kind','图件类型',[['','全部图件'],['figure','编号图'],['display','嵌入图式'],['candidate','候选预览']]));
 function update(){
  const kw=term(),type=$('#kind').value;
  let text='',n=0;
  for(const a of d.assets){
   const k=a.status==='candidate'?'candidate':a.kind;
   const name=k==='candidate'?'候选预览':a.number?'图 '+a.number:'嵌入图式';
   if(type&&type!==k||!match([name,a.id,a.subject,a.unit,a.host,a.decision,a.label,a.source,a.title].join(' '),kw))continue;
   n++;
   const p=a.final_page?paper('new',a.final_page,'定稿第 '+a.final_page+' 页'):'未入稿';
   text+='<article class="block" id="asset-'+a.id+'"><div class="row"><strong>'+a.id+'　'+name+'</strong> '+route(a.unit,a.unit)+'　'+p+'</div><h2>'+html(a.subject)+'</h2><p>'+html(a.decision)+'</p><p class="path">'+html(a.label||a.host)+'　'+html(a.source)+'</p>';
   if(a.img)text+='<img src="'+a.img+'" alt="'+html('候选图 '+a.id+' '+a.subject)+'">';
   else text+='<details><summary>主归属与引用位置</summary><p class="path">'+html(a.host_file)+' @ '+a.input_at+'<br>'+html(a.other_refs||'无独立引用')+'</p></details>';
   text+='</article>';
  }
  feedback(n,'件图',text);
 }
 $('#kind').onchange=update;
 if(id!=='figures')$('#query').value=id;
 onInputs(update);update();
}
function sources(){
 frame('文献核对','逐条列出 40 个书目条目的 68 处调用与实际查阅位置。合列记录区分各篇文献的作用。链接指向核查版本，适用范围以说明为准。',search('查作者、文献号、单元、术语')+chk('notes','只看另有说明的条目'));
 function update(){
  const kw=term();
  const found=d.bib.filter(b=>(!$('#notes').checked||b.scope!=='已核所用位置')&&match('['+b.number+'] '+Object.values(b).join(' '),kw));
  let text='';
  for(const b of found){
   const refs=b.callers.split(' | ').map(x=>route(x.split('@')[0],x.replaceAll('~',' '))).join('　');
   text+='<article class="block bibitem"><div class="row"><h2>['+b.number+']　'+html(b.key)+'</h2>'+paper('new',b.page,'书目第 '+b.page+' 页')+'</div><div class="kicker">'+html(b.scope)+'</div><p>'+cite(b.works)+'</p><p>'+cite(b.evidence)+'</p><p>'+cite(b.use)+'</p><p>调用　'+refs+'</p></article>';
  }
  feedback(found.length,'项文献',text);
 }
 onInputs(update);update();
}
function mount(){
 const id=location.hash.slice(1);
 let view='report';
 if(id==='anchors'||id==='sources')view=id;
 else if(id==='figures'||d.assets.some(a=>a.id===id))view='figures';
 else if(id==='compare'||id==='all'||d.units.some(u=>u.id===id))view='compare';
 for(const el of document.querySelectorAll('nav a')){
  const on=el.hash==='#'+view;
  el.classList.toggle('active',on);if(on)el.setAttribute('aria-current','page');else el.removeAttribute('aria-current');
 }
 work.hidden=view==='report';summary.hidden=!work.hidden;
 if(view==='compare')compare(id==='compare'?lastUnit:id);
 if(view==='anchors')anchors();
 if(view==='figures')figures(id);
 if(view==='sources')sources();
 window.scrollTo(0,0);
}
window.addEventListener('hashchange',mount);
mount();
