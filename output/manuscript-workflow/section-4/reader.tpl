<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none';style-src 'unsafe-inline';script-src 'unsafe-inline';img-src data:;object-src 'none';base-uri 'none';form-action 'none'">
<title>第四节校读 · 不变测度的泛型刚性</title>
<style>@@CSS@@</style></head><body>
<header><div class="wide mast"><div class="brand"><span class="seal">§4</span><div><b>不变测度的泛型刚性</b><small lang="en">Generic rigidity of invariant measures</small></div></div>
<nav aria-label="校读视图"><button data-tab="outline">证明路线</button><button data-tab="compare">逐段对照</button><button data-tab="figures">插图</button><button data-tab="tests">验收</button></nav>
<a class="cta" data-file="paper" download="manuscript-4e4ae68.pdf">下载定稿 ↓</a></div></header>
<main class="wide">
<section id="outline" hidden>
<div class="lead"><div class="start"><div class="label">定理 1.3　 /　 第 16–33 页</div>
<h1>从一条同宿轨道<br>到测度唯一性</h1>
<p>底面均布已限制了轨道平均的所有弱聚点。横截同宿回返迫使正频和在周期轨道附近为常数。单侧 Fourier 展开再把这一性质传到整个单位切丛。</p>
<div class="row"><button class="primary" data-go="14-6">对照乘子分类　→</button><a data-file="report" download="第四节修订报告.pdf">六页中文报告 ↓</a></div></div>
<figure><button class="showphoto" data-img="15" aria-label="放大图 15"><img id="hero" alt="度量扰动下周期轨道与横截同宿点的延续"></button><figcaption><button data-art="15">图 15　两个横截面、两次延续　↗</button></figcaption></figure></div>
<div class="linehead"><h2>按证明次序阅读</h2><small>选择任一段，直接核对排印稿与 TeX</small></div>
<div id="chapters"></div>
</section>
<section id="compare" hidden>
<div class="compareTop"><div><div class="label">逐段对照　 /　 87 组</div><h1 id="pairtitle"></h1></div>
<div class="row"><div class="toggle" role="group" aria-label="阅读方式"><button data-mode="page">排印稿</button><button data-mode="tex">TeX</button></div><div class="row stepping"><button id="prev" aria-label="上一组">←</button><span id="counter" aria-live="polite"></span><button id="next" aria-label="下一组">→</button></div></div></div>
<div id="filters"><select id="unit" aria-label="按小节筛选"></select><select id="kind" aria-label="按修订类型筛选"><option value="all">全部处理</option><option value="focus">重点 15 组</option><option value="edit">有调整</option><option value="move">论证与图位移动</option><option value="same">原样保留</option></select>
<input type="search" id="find" placeholder="搜索关键词、标签或 TeX" aria-label="搜索原文、定稿与说明">
<button id="reset">清除筛选</button></div>
<select id="jump" aria-label="定位段落或推导"></select>
<p id="why"></p><div id="related" class="row"></div>
<div id="pair" aria-live="polite"></div>
<div class="tip" id="tips"></div>
</section>
<section id="figures" hidden><div class="linehead"><h1>图 9–15</h1><small>正文中的七幅编号图　 /　 含英文图注</small></div><div id="strip" role="group" aria-label="选择插图"></div><div class="plate"><div id="artPicture"></div><div id="artText"></div></div></section>
<section id="tests" hidden><div class="linehead"><h1>验收与下载</h1><small>cbf6b03　→　4e4ae68</small></div>
<div class="facts">
<article><h2>修改边界</h2><p>改动局限于第四节节首、五个小节和图 15。正文其余 53 份 TeX 保持逐字节一致。保留原有 129 个语义标签及其编号，新增 §4.4.4 与 §4.5.5 两个标题。</p>
<p>图 9 的环面只属于纯旋转模型。图 12 的分离限于图示局部弧。图 15 增加周期轨道与定点的延续，原有两幅子图改为 (b)、(c)。</p></article>
<article><h2>数学审读</h2><p>全文 36 个正式陈述逐字保留。26 个编号公式中，仅式 (4.2) 在角增量上标明 q 步。第四节没有发现需要改变结论或增补假设的问题。</p><p>第 7.2 节有一处既有文献疑点，详见中文报告第六页。该论证不在定理 1.3 的依赖中。</p></article>
<article><h2>编译和发布</h2><p>定稿共 46 页。41 个书签与目录相符。未检出未定义引用、重复标签、缺字或盒子警告。远端新克隆与交付源码分别重编，逐页渲染、224 个命名目标和 383 个链接区域均一致。</p><p>仅发布到独立的 Overleaf 仓库。审读资料留在本地。</p></article>
<article><h2>离线文件</h2><div class="downloads"><a data-file="paper" download="manuscript-4e4ae68.pdf">46 页定稿 ↓</a><a data-file="base" download="manuscript-cbf6b03.pdf">43 页原稿 ↓</a><a data-file="tex" download="source-4e4ae68.zip">全部 TeX 源码 ↓</a><a data-file="report" download="第四节修订报告.pdf">中文报告 ↓</a><a data-file="pairs" download="第四节对照.csv">段落索引 ↓</a><a data-file="symbols" download="符号核对.csv">新旧符号清单 ↓</a><a data-file="style" download="STYLE.md">写作规范 ↓</a></div></article></div>
<h2>记号与作用对象</h2><div class="notation">
<div><b>几何微分与对偶</b><span>dFₓ　 /　 (dFₓ)*</span><p>向量随微分向前，余向量由线性对偶反向拉回。接触形式先取度量对偶再回到单位切丛。</p><button data-go="12-4">查看图式与求值　→</button></div>
<div><b>形式、度量与测度</b><span>Φ<sup>*</sup>ω　 /　 p<sup>*</sup>g　 /　 F<sub>#</sub>μ</span><p>形式和度量拉回，测度前推。保留参考度量、交点角参数和覆盖对合在 currents 上的星号。</p><button data-go="15-19">查看覆盖与下降　→</button></div>
<div><b>固定时间与变时返回</b><span>D<sub>w</sub>Φ<sup>q</sup>　 /　 Φ<sub>q</sub><sup>q</sup></span><p>前者是 q 次实际返回的线性化。后者是缩放后一次提升的 q 次迭代，角变量取实值。</p><button data-go="14-24">查看商空间推导　→</button></div></div>
</section>
</main>
<footer class="wide"><span>闭测地线的闭合引理与均匀分布</span><span>离线校读　·　4e4ae68</span></footer>
<dialog id="zoom"><div><b id="ztitle"></b><div class="row"><button id="zscale">原始尺寸</button><button id="zclose">关闭 ×</button></div></div><div class="pan"><img id="zoomed" alt=""></div></dialog>
<script id="dataset" type="application/json">@@JSON@@</script>
<script>@@JS@@</script>
</body></html>
