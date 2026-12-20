from paper import *
html=(A/'review-template.html').read_text()
css="""#ks-fig .cut{max-width:838px;overflow:hidden}
#ks-fig.local .cut{aspect-ratio:668/421}
#ks-fig.local img{width:148.35%;margin-left:-48.35%}
#ks-toggle[aria-pressed=true]{background:#e4f2ef;color:#00574d}
@media(max-width:540px){nav{justify-content:space-between;gap:4px}nav button{font-size:clamp(12px,3.48vw,14px)}#ks .tools{gap:5px;font-size:12.5px}#ks .tools>*{padding:5px 7px}}
@media(max-width:365px){#ks .intro .tools{display:grid;grid-template-columns:1fr 1fr;width:100%}#ks .intro .tools>*{justify-content:center}}
"""
js="""$('ks-source').onclick=()=>goUnit('U014',rows.find(r=>r.id==='A027'));
const ksAlt=$('ks-fig').querySelector('img').alt,ksInstruction=$('ks-explain').textContent;
function localView(local){
 $('ks-fig').classList.toggle('local',local);
 $('ks-fig').querySelector('img').alt=local?'两行截面图从左到右均为所示两弧不交、横截与相切。':ksAlt;
 $('ks-toggle').setAttribute('aria-pressed',String(local));
 $('ks-toggle').textContent=local?'显示全图':'只看截面';
 $('ks-explain').textContent=local?'比较 (b) 与 (e) 处的两条切线。哪些信息可以从截面直接读出？':ksInstruction;
 $('ks-notes').hidden=local;
 $('ks-local').hidden=!local;
}
$('ks-toggle').onclick=()=>localView(!$('ks-fig').classList.contains('local'));
$('ks-reset').onclick=()=>{localView(false);$('ks-toggle').focus();window.scrollTo(0,0)};
"""
for a,b in [
 ('返回模型与符号审阅','横截性、返回模型与符号审阅'),('全文符号与返回模型　·　8296035 → 6c32e7e','符号与动力系统图解　·　8296035 → cbf6b03'),
 ('图 12　Birkhoff','图 13　Birkhoff'),('两版论文、图 9 和验收报告','两版论文、图 9、图 12 和验收报告'),
 ('<button data-mode="models" aria-pressed="true">','<button data-mode="ks" aria-pressed="true">横截性</button><button data-mode="models" aria-pressed="false">'),
 ('<div id="models">',(N/'ks-panel.html').read_text()+'<div id="models" hidden>'),
 ("active='models'","active='ks'"),("['models','read','diff','sig']","['ks','models','read','diff','sig']"),
 ("$('model-source').onclick=",js+"$('model-source').onclick="),('</style>',css+'</style>')]:
 assert a in html,a
 html=html.replace(a,b)
(N/'review-template.html').write_text(html)
script=(A/'review.py').read_text().replace("pdfs={'old'","pdfs={'plate':b64(F/'figure-12.pdf'),'old'").replace("assert '@@' not in template", "template=template.replace('@@plateimg@@',b64(F/'figure-12.png'))\nassert '@@' not in template")
script=script.replace("u['notation_history']+' '+u['change_summary']","u['notation_history']+' '+(us[u['id']]['change_summary'] if u['id']=='U012' else u['change_summary'] if u['id']=='U014' else '')")
(N/'review.py').write_text(script)
test=Path('/private/tmp/return-models.5IeBFAUw/reader.cjs').read_text()
count=html.count('data-pdf="')
assert count==22,count
for a,b in [(str(A),str(N)),('300','303'),("article',52","article',56"),("changed_total=52","changed_total=56"),("verified_images=4","verified_images=5"),("pdf_links=15","pdf_links=22"),('blob:"]\',15','blob:"]\',22')]:
 assert a in test,a
 test=test.replace(a,b)
test=test.replace("await screen('desktop');","""await count('img',5);
await screen('desktop');
const checkPlate=async tag=>{
 await mode('ks');await tab.locator('#ks-toggle').click();
 assert.equal(await tab.locator('#ks-notes').isVisible(),false);
 assert.equal(await tab.locator('#ks-toggle').getAttribute('aria-pressed'),'true');
 await screen('local-'+tag);
 await tab.locator('#ks-reset').click();
 assert.equal(await tab.locator('#ks-notes').isVisible(),true);
 await tab.locator('#ks-source').click();assert.equal(await tab.evaluate(()=>document.activeElement.id),'row-A027');
 await count('#row-U014-5',1);await count('#row-U014-6',1);
};
await checkPlate('desktop');await mode('models');await screen('models');""")
test=test.replace("await mode('models');await screen('phone');","await mode('ks');await screen('phone');await checkPlate('phone');await mode('models');await screen('models-phone');")
test=test.replace("assert.deepEqual(reqs,[]);", """await mode('ks');await tab.setViewportSize({width:320,height:740});await screen('narrow');
assert.deepEqual(reqs,[]);""")
(L.parent/'reader.cjs').write_text(test)
