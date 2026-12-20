# 当前发布与核验

**Overleaf main 已核对至 cbf6b03。** [第 23 页](ks-transversality/final/main.pdf#page=23)在定义 4.5 后新增图 12。图 (e) 指向命题 4.4 所用的横截同宿点。第 18 页返回模型仍为图 9，第 24 页 Birkhoff 扭转为图 13。

[最新论文](ks-transversality/final/main.pdf) · [60 份 TeX](ks-transversality/final/source.zip) · [图 12 矢量版](ks-transversality/final/figure-12.pdf) · [七页报告](ks-transversality/final/report.pdf) · [离线审阅](ks-transversality/final/review.html)

[本轮验收说明](ks-transversality/REPORT.md) · [完整工作包](ks-transversality/final/review-package.zip) · [校验值](ks-transversality/DELIVERY.sha256) · [恢复步骤](ks-transversality/RESUME.md) · [写作规范](STYLE.md) · [单元](units.csv) · [图件](assets.csv)

本层清单以 6c32e7e 为本轮起点，累计符号对照以 8296035 为起点。在本目录执行以下命令即可核对正式目录。若有更新，先保留新编辑，按列出的单元及其依赖关系复查。

~~~sh
python3 ks-transversality/verify.py --compare ../../overleaf
~~~

## 历史版本 6c32e7e

加入返回模型图的[43 页论文](return-models/final/main.pdf)、[图 9](return-models/final/figure-9.pdf)、[验收说明](return-models/REPORT.md)、[历史单元](return-models/units.csv)、[图件](return-models/assets.csv)、[审阅包](return-models/final/review-package.zip)和[校验表](return-models/DELIVERY.sha256)均保留。使用以下命令可核对图 12 插入前的起点。

~~~sh
python3 return-models/verify.py --compare ks-transversality/base/source
~~~
