const {chromium}=require(process.env.HOME+'/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright');
const path=require('node:path'),{pathToFileURL}=require('node:url'),assert=require('node:assert/strict'),fs=require('node:fs'),crypto=require('node:crypto');
const root=__dirname, doc=path.join(root,'final','review.html'),save=path.join(root,'checks','reader');
const wanted=JSON.parse(fs.readFileSync(path.join(save,'content.json'),'utf8'));
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
(async()=>{
const browser=await chromium.launch({headless:true,channel:'chrome',args:['--disable-background-networking','--no-first-run','--disable-default-apps']});
try{
 const context=await browser.newContext({viewport:{width:1440,height:1040},offline:true,acceptDownloads:true});
 let reqs=[],errs=[],screens=[],result={};
 await context.route(/^https?:/,r=>{reqs.push(r.request().url());r.abort()});
 const tab=await context.newPage();tab.setDefaultTimeout(6500);
 tab.on('pageerror',e=>errs.push(String(e)));tab.on('console',m=>{if(m.type()==='error')errs.push(m.text())});
 await tab.goto(pathToFileURL(doc).href);
 await tab.evaluate(()=>document.fonts.ready);
 assert.deepEqual(errs,[]);
 const screen=async (name,fullPage=false)=>{
 await tab.evaluate(()=>Promise.all([...document.images].filter(i=>i.offsetWidth&&i.src).map(i=>i.decode())));
 const a=await tab.evaluate(()=>[innerWidth,document.documentElement.scrollWidth,[...document.querySelectorAll('#pair pre,.ch,.facts>article,.path,.column,.bar,.compareTop,#filters,.lead,#dictionary article,#diffs summary,#diffs pre,#why')].filter(n=>n.scrollWidth>n.clientWidth+2).map(n=>n.className||n.id)]);
 screens.push([name,...a]);await tab.screenshot({path:path.join(save,name+'.png'),fullPage});assert.equal(a[0],a[1],name);assert.equal(a[2].length,0,name+': '+a[2]);
 };
 const go=async id=>{await tab.selectOption('#jump',String(id))};
 const choose=async id=>{await tab.click('[data-tab='+id+']')};
 await screen('start');await tab.click('[data-img]');assert(await tab.isVisible('#zoom'));await tab.click('#zscale');await tab.keyboard.press('Escape');
 await tab.click('#outline [data-go="11"]');assert.equal(await tab.inputValue('#jump'),'11');await screen('definition');
 await tab.keyboard.press('ArrowRight');assert.equal(await tab.inputValue('#jump'),'12');
 await tab.keyboard.press('ArrowLeft');assert.equal(await tab.inputValue('#jump'),'11');
 await tab.click('#pair .paper');assert(await tab.isVisible('#zoom'));await tab.click('#zclose');
 await choose('symbols');assert.equal(await tab.locator('#dictionary article').count(),21);await screen('symbols',true);
 await tab.click('#dictionary [data-go="25"]');assert.equal(await tab.inputValue('#jump'),'25');await screen('norm');
 const checks=await tab.evaluate(async()=>{
  const problems=[];
  for(const r of db.rows){
   current=r.id;mode='page';renderPair();
   await Promise.all(all('#pair img').map(i=>i.decode()));
   const imgs=all('#pair img');
   if(imgs.length!==r.before.length+r.after.length||imgs.some(i=>!i.complete||i.naturalWidth<850||!i.offsetHeight))problems.push([r.id,'pages']);
   if(all('#pair button.paper').some(i=>i.getBoundingClientRect().height<18))problems.push([r.id,'size']);
   for(const t of r.related)if(!db.rows.some(q=>q.id===t))problems.push([r.id,t]);
   mode='tex';renderPair();const p=all('#pair pre');if(p.length!==2||p[0].textContent!==r.old||p[1].textContent!==r.new)problems.push([r.id,'tex']);
  }
  return {pairs:db.rows.length,rows:db.heads.length,problems};
 });
 assert.deepEqual(checks.problems,[]);result.views=checks;
 await go('30');await screen('source');
 for(const k of ['mult','norm','limit','focus']){
 await tab.selectOption('#kind',k);const n=await tab.locator('#jump option').count();assert(n>0&&n<44);result[k]=n;
 }
 await tab.click('#reset');await tab.fill('#find','CountingCurrent');assert(await tab.locator('#jump option').count()>5);
 await tab.fill('#find','zzzz00qqq');assert(await tab.isDisabled('#jump'));await tab.click('#reset');assert.equal(await tab.locator('#jump option').count(),44);
 await choose('tests');assert.equal(await tab.locator('#diffs details').count(),12);await screen('accept',true);
 await tab.locator('#diffs summary').first().click();assert(await tab.locator('#diffs details pre').first().isVisible());
 result.downloads={};for(const [id,hash] of Object.entries(wanted.document_sha256)){
  const [file]=await Promise.all([tab.waitForEvent('download'),tab.click('#tests [data-file='+id+']')]);
  const hh=sha(fs.readFileSync(await file.path()));assert.equal(hh,hash,id);result.downloads[id]=hh;await file.delete();
 }
 for(const width of [390,340,820,1050]){
  await tab.setViewportSize({width,height:844});await choose('outline');await screen('start'+width);
  await tab.locator('#chapters .ch').nth(2).click();assert.equal(await tab.inputValue('#unit'),'U017');
  await tab.click('[data-mode="page"]');await go(13);await screen('mult'+width);assert.equal(await tab.evaluate(()=>document.querySelector('#find').offsetWidth===document.querySelector('#jump').offsetWidth),width<701);
  await tab.click('[data-mode="tex"]');await screen('source'+width);
  await choose('symbols');await screen('symbols'+width);
  await choose('tests');await screen('accept'+width);
 }
 result.screens=screens;result.requests=reqs;result.errors=errs;assert.deepEqual(reqs,[]);assert.deepEqual(errs,[]);
 result.sha256=sha(fs.readFileSync(doc));assert.equal(result.sha256,wanted.review_html_sha256);
 fs.writeFileSync(path.join(save,'reader-qa.json'),JSON.stringify(result,null,2)+'\n');
 console.log('passed',checks,screens.length,'views;',Object.keys(result.downloads).length,'downloads, 0 network requests');
}finally{await browser.close()}
})().catch(e=>{console.error(String(e).slice(0,700));process.exitCode=1});

