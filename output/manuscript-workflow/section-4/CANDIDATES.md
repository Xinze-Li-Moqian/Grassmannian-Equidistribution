# 未入稿的两件候选图

原始预览和下列替代稿都留在本地。以 A018 和 A024 的同一图件版本管理，未另占论文图号。替代稿用论文的字体和栏宽独立编译，图下的 Preview 1 仅为各自预览文件内的标题。每个方案都附有可编辑的 TikZ 片段及图注。

## A018　仅合并几何部分

[原候选](checks/sector/figure.png) 的两条增长曲线重复了证明中相邻的上下界。建议保留端点交替的三幅原图，若作者想加强扇形反证的直观性，再把候选的左半幅作为图 16 的 (d)。这样前面引用 (a)–(c) 的位置不变，§5.2 只需在 Jordan 区域那一段引用 (d)。四幅并排会缩小原三幅圆盘，正文暂沿用较大的三联图。

![A018 合并预览](checks/previews/A018.png)

(d) 中两条从 x 到同一理想端点的 g 射线是反证的假设。虚线是辅助双曲射线，绿色边界限定双曲宽度，红色扇形以 g 的面元估计。比较的是同一区域的两种面积界。原稿对增长阶和 Hölder 常数的证明完整保留。

[四联图 PDF](checks/previews/A018.pdf) · [TikZ](checks/previews/A018-merge.tex) · [英文图注](checks/previews/A018-caption.tex) · [原候选源码](candidates/sector.tex)

## A024　按实际时间约定重画

[原候选](checks/specification/figure.png) 将周期 P 标在最后一段右方。作为单一示例可以成立，但恰好略过了证明里最需要分清的另一种位置。若作者希望补图，建议改用下图，在第 41–42 页叙述末端误差的地方引用。现有推导可独立阅读，保留正文页数。

![A024 时间差预览](checks/previews/A024.png)

上图令 $a_j=j(L+T)+r_j$。画图单位取 $L=109$、$T=25$、$\delta=13$，三次位移为 0、7、15。相邻差为 7、8，间隙为 32、33。末位移已大于容差，但相邻差满足要求。末端 $E=392$，名义总长 402，单凭周期界 $|\tau-402|\le39$ 无法确定二者先后。下图单独放大末段两种可能的相对位置，并不宣称任意数值都由同一条周期轨道实现。

一般有 $E=k(L+T)-T+r_{k-1}$，故 $|E-\tau|\le T+(2k-1)\delta$。加入段间空隙并改分母时仍可用正文的上界。时间约定见 [Gelfert–Ruggiero §6.1](https://arxiv.org/pdf/1703.07455v2#page=27)。

[重画预览 PDF](checks/previews/A024.pdf) · [TikZ](checks/previews/A024-revised.tex) · [英文图注](checks/previews/A024-caption.tex) · [原候选源码](candidates/specification.tex)
