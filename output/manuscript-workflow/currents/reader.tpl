<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none';style-src 'unsafe-inline';script-src 'unsafe-inline';img-src data:;object-src 'none';base-uri 'none';form-action 'none'">
<title>Geodesic currents · 新旧记号与原稿对照</title>
<style>@@CSS@@</style></head><body>
<header><div class="wide mast"><div class="brand"><span class="seal">η<sub>c</sub></span><div><b>闭测地线与计数流</b><small lang="en">Geodesic currents</small></div></div>
<nav aria-label="校读视图"><button data-tab="outline">导读</button><button data-tab="symbols">记号表</button><button data-tab="compare">逐段对照</button><button data-tab="tests">验收与下载</button></nav>
<a class="cta" data-file="paper" download="manuscript-0da7531.pdf">下载定稿 ↓</a></div></header>
<main class="wide">
<section id="outline" hidden>
<div class="lead"><div class="start"><div class="label">定理 1.4　 /　 §§5–7　 /　 第 33–46 页</div>
<h1>一条闭测地线<br>给出两种测度</h1>
<p>计数流 <i>η<sub>c</sub></i> 在理想端点对上记录各条提升及其重数。轨道测度 <i>ν<sub>γ</sub></i> 在单位切丛上记录弧长与方向。角刚性论证用前者计算交数，再用后者确定方向分布。</p>
<div class="row"><button class="primary" data-go="11">对照计数流的定义　→</button><a data-file="report" download="记号修订与核查.pdf">五页中文报告 ↓</a></div></div>
<figure><button class="showphoto" data-img="16" aria-label="放大图 16"><img id="hero" alt="图 16，共同理想端点与交错线对"></button><figcaption><button data-go="8">图 16　理想端点与交错线对　↗</button></figcaption></figure></div>
<div class="linehead"><h2>按论证次序阅读</h2><small>选择小节，查看新旧排印稿或 TeX</small></div>
<div id="chapters"></div>
</section>
<section id="compare" hidden>
<div class="compareTop"><div><div class="label">逐段对照　 /　 44 组</div><h1 id="pairtitle"></h1></div>
<div class="row"><div class="toggle" role="group" aria-label="阅读方式"><button data-mode="page">排印稿</button><button data-mode="tex">TeX</button></div><div class="row stepping"><button id="prev" aria-label="上一组">←</button><span id="counter" aria-live="polite"></span><button id="next" aria-label="下一组">→</button></div></div></div>
<div id="filters"><select id="unit" aria-label="按小节筛选"></select><select id="kind" aria-label="按主题筛选"><option value="all">全部主题</option><option value="focus">建议先读</option><option value="mult">提升与重数</option><option value="norm">归一化与变分</option><option value="limit">收敛与前推</option></select>
<input type="search" id="find" placeholder="搜索正文、标签或 TeX" aria-label="搜索原文、定稿与说明">
<button id="reset">清除筛选</button></div>
<select id="jump" aria-label="定位段落或推导"></select>
<p id="why"></p><div id="related" class="row"></div>
<div id="pair" aria-live="polite"></div>
<div class="tip" id="tips"></div>
</section>
<section id="symbols" hidden>
<div class="linehead"><h1>记号与作用对象</h1><a data-file="symbols" download="新旧记号对照.csv">下载 21 项对照表 ↓</a></div>
<div id="dictionary">@@DICT@@</div>
</section>
<section id="tests" hidden><div class="linehead"><h1>验收与下载</h1><small>4e4ae68　→　0da7531</small></div>
<div class="facts">
<article><h2>修改范围</h2><p>九个正文单元、图 16、宏和参考文献共 12 份 TeX 有改动。另 48 份源文件逐字节保留。图 16 改用两对端点 {a, b}、{a′, b′}，将 c 留给自由同伦类。</p><p>新增定义 5.3、5.4。原引理 5.3 与命题 5.4 顺延为引理 5.5 与命题 5.6。保留全部原有标签、26 个公式号及 21 个图号。</p></article>
<article><h2>数学核查</h2><p>四个主结果逐字保留。复核了满周期标号、定向双覆盖、横截积分与混合度量上界。标记长度按实际遍历次数计，转为轨道概率时分子和分母中的重数抵消。</p><p>§7.2 引用的一篇预印本中，辅助引理对回返时间缺少限制。周期点给出反例。文内另有独立依据。见中文报告第 5 页。</p></article>
<article><h2>编译与发布</h2><p>定稿 47 页，未检出编译警告、缺字或失效的内部引用。源码包与 Overleaf 新克隆分别从空目录重编，逐页渲染、228 个命名目标和 396 个链接区域均与定稿相符。</p><p>仅向独立的 Overleaf 仓库发布论文源码。工作报告与本页均保留在本地。</p></article>
<article><h2>离线文件</h2><div class="downloads">@@DOCS@@</div></article></div>
<div class="linehead"><h2>全部改动文件</h2><small>展开任一项可查看完整差异</small></div>
<div id="diffs">@@DIFF@@</div>
</section>
</main>
<footer class="wide"><span>闭测地线的闭合引理与均匀分布</span><span>离线校读　·　0da7531</span></footer>
<dialog id="zoom"><div><b id="ztitle"></b><div class="row"><button id="zscale">放大</button><button id="zclose">关闭 ×</button></div></div><div class="pan"><img id="zoomed" alt=""></div></dialog>
<noscript>请打开本地脚本支持以便对照两版 PDF，也可直接阅读同目录中的中文报告。</noscript>
<script id="dataset" type="application/json">@@JSON@@</script>
<script>@@JS@@</script>
</body></html>
