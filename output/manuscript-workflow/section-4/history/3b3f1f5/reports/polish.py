from pathlib import Path
import sys
def edit(n, a,b):
 path=Path('reports')/('p%d.tex'%n)
 raw=path.read_text()
 assert raw.count(a)==1,(n,a)
 path.write_text(raw.replace(a,b))
edit(1,r'''第 2 节已将对称轨道平均的每个弱聚点限制在 $\mathcal P_g$ 中。第四节只需证明，对 $\mathcal C$ 中 Baire 泛型的 $g$，''',r'''式 (2.1) 按总弧长归一化。投影、流不变性和速度反演对称性给出第一个推论，第四节的唯一性给出第二个推论。''')
edit(1,r'''          \mathcal P_g=\{\bar\mu_g\}.''',r''' \pi_\#\mu_N\rightharpoonup\frac{\dd\Ar{g}}{\Ar{g}}
 \quad\Longrightarrow\quad
 \text{每个弱聚点均属于 }\mathcal P_g
 \quad\xRightarrow{\ \mathcal P_g=\{\bar\mu_g\}\ }\quad
 \mu_N\rightharpoonup\bar\mu_g .''')
edit(1,'这个量词' if False else '均布序列，结论则适用于该度量的每条底面均布序列。','底面均布序列，结论则适用于该度量的每条此类序列。')
edit(1,'Katok、Knieper、Weiss 的猜想和 Han 的遍历情形紧随其后',r'''\href{https://akatok.s3.amazonaws.com/pub/AKCMP1991.pdf\#page=3}{Katok、Knieper、Weiss 的猜想}和 \href{https://arxiv.org/pdf/2611.18817v1\#page=3}{Han 的遍历情形}紧随其后''')
edit(1,r'\Note{建议优先',r'''\vspace{7pt}
\begin{center}
\begin{tikzpicture}[every node/.style={font=\sffamily\small},e/.style={-{Latex[length=1.55mm]},line width=.65pt,color=accent}]
\node[anchor=west] (O) at (0,0) {任意开集 $\mathcal U$};
\node[anchor=west] (H) at (3.65,.54) {原轨道双曲};
\node[anchor=west] (E) at (3.65,-.54) {无理椭圆型};
\node (T) at (10,0) {$\Gamma\subset\mathcal K_{g_0}$ 双曲};
\node[anchor=east] (R) at (16.10,0) {刚性度量 $\in\mathcal U$};
\draw[e] (O.east) -- (H.west);
\draw[e] (O.east) -- (E.west);
\draw[e] (H.east) --node[above,font=\sffamily\footnotesize]{沿用} (T.west);
\draw[e] (E.east) --node[below,font=\sffamily\footnotesize]{引理 4.7} (T.west);
\draw[e] (T.east) --node[above,font=\sffamily\footnotesize]{§4.5} (R.west);
\end{tikzpicture}
\end{center}
\Note{建议优先''')
edit(2,'由此得到沿纤维的旋转不变性，再由流和旋转遍及全丛。',r'由此 $W=S^gM\setminus\supp(u-c)$ 对纤维旋转不变。结合沿流不变性，$W$ 覆盖全丛。')
edit(2,'在回返弧上','在横截回返弧上')
edit(3,'另由 Contreras 的泛型定理给出',r'另由 \href{https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf\#page=5}{Contreras 的泛型定理}给出')
edit(3,r'\end{minipage}'+'\n' if False else r'恢复余项后，还要同时证明周期点的存在与双曲性。}'+'\n'+r'\end{minipage}',r'''恢复余项后，还要同时证明周期点的存在与双曲性。}
\end{minipage}
\Block{两幅对照图的使用范围}{图 9 在第 19 页，图 12 在第 24 页}
\ty{图 9 用空心、实心标记 $v$ 与 $Av$。右侧环面属于纯旋转模型。图 12 的两行有相同的局部截痕，左侧的周期轨道才区分同宿和异宿。图 (a)、(d) 只说画出的弧不相交。图 (e) 给出判据所需的横截情形。}''')
edit(4,r'矩阵乘积的逐项相减',r'矩阵乘积的望远镜求和')
edit(4,r'\Block{前移',r'''\Block{一个容易漏掉的符号}{图 14(b) 示意正扭转}
\ty{对 $\Theta(\theta,h(\theta))=\theta+2\pi p$ 求导，得 $\Theta_\theta-1=-\Theta_s h'$。代入 $\det(D\Phi_q^q-I)$ 后，右侧为 $-\Theta_s[S_\theta+(S_s-1)h']$。因此 $b<0$ 时须取向下穿越。}
\Block{前移''')
edit(5,'一次同宿轨道','一条同宿轨道')
edit(5,'Contreras–Oliveira 定理 A',r'\href{https://arxiv.org/pdf/2205.14848v2\#page=2}{Contreras–Oliveira 定理 A}')
edit(6,'再在底面取光滑收敛到它的解析度量 $g_j$。',r'再用引理 4.10 在底面取光滑收敛到它的解析度量 $g_j$。')
edit(6,'Mamani 第二版引理 6.2 的时间估计可能受周期返回影响，正文已有并列出处。',r'\href{https://arxiv.org/pdf/2309.08091v2\#page=13}{Mamani v2 引理 6.2} 对时间没有上界。周期点在周期的任意正整数倍回到自身，距离为零却不能推出时间很短。正文已并列引述 \href{https://arxiv.org/pdf/1703.07455v2\#page=28}{Gelfert–Ruggiero 推论 6.4}。')
edit(6,'两套 46 页渲染和全部链接区域均与定稿一致。','两套 46 页渲染、224 个命名目标与 383 处链接区域均与定稿一致。')
edit(6,r'\end{tabularx}\par',r'''\end{tabularx}\par
\Block{复查入口}{工作包中的记录}
\ty{中文总报告按六项问题索引。逐段对照保留原文、定稿、移动方向和行号。数学核对表记录关键等式及假设，出处表列文献版本和页码。六个修订单元全部通过，其余十九个单元原样复核。}''')
