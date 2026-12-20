from paper import *
d=N/'reports'
q=d/'p1.tex'
s=once(q.read_text(),r'Liouville 概率 &',r'''对称轨道测度 & $\orbmeas{\gamma}$ & \same。两向各半，质量为实际遍历长度。\\
Liouville 概率 &''')
s=once(s,r'覆盖群与周期元 &',r'''变度量的长度 & $\Len{g_t}(C_g)$ & $\Len{g_t}(\lu)$，$g$ 固定，$g_t$ 随参数改变。\\
覆盖群与周期元 &''')
s=s.replace('在端点空间取弱极限','在端点对空间取弱极限').replace('在端点对空间检验。','以紧支连续函数检验。')
s=s.replace('一个是数值，一个用于积分。','前者是数值，后者用于积分。')
s+=r"""
\Note{完整对照表含 21 项用法。对照文件另列 16 处交数，以及四处形似配对、实为复指数中虚数单位的 $i$。}
"""
q.write_text(s)
q=d/'p2.tex'
s=q.read_text().replace('蓝线与红线的端点改为','蓝、红两线的端点为').replace('两个端点对交错时才相交。左图中实际 $g$ 测地线和辅助双曲线有相同端点。','两线相交当且仅当端点交错。左图中 $g$ 测地线与双曲线共端点。')
s=s.replace('用满周期标号，每条轴正好出现 $m$ 次。','每条轴恰好出现 $m$ 次。')
s=once(s,r'\Block{满周期',r'''\para{换一条提升只置换求和项。紧集中的所有直线都经过某个公共紧球，而一段紧的周期弧只有有限个平移像与该球相交。因此点质量之和在局部有限。}
\Block{满周期''')
q.write_text(s)
q=d/'p3.tex'
s=q.read_text().replace('直接配出长度的流是','直接给出长度的流为').replace('本文只作换算说明，仍采用式 (5.1)。','本文仍用式 (5.1)。')
s=once(s,r'''沿单位 $g$ 弧长的角积分是 $2|v|_h/\pi$，所以 $\Len{h}(\lu)$ 的上界为 $\frac1{2\pi}\int_{S^gM}|v|_h\,\dd\Liouville{g}$。}''',r'''按 $g$ 弧长计算，单位长度的角积分为 $2|v|_h/\pi$。配上倒数系数后得到}
\[
 \Len{h}(\lu)\le \frac1{2\pi}\int_{S^gM}|v|_h\,\dd\Liouville{g}(x,v).
\]
\para{若 $h=e^{2f}g$，则单位 $g$ 向量的 $h$ 长度为 $e^f$。由面积投影，上界化为 $\int_M e^f\,\dd\Ar{g}$。}''')
s=s.replace('这里的密度在实际测地线上计算。','此处的密度用弧长和交角表示。')
s+=r'''\Note{独立换算可取曲率为 $-1$ 的闭定向曲面。将自交乘 $(\pi/2)^2$，可得 $(\pi/2)\Ar{g}=\pi^2|\chi(M)|$，与同文命题 15 一致。}'''
q.write_text(s)
q=d/'p4.tex'
s=q.read_text().replace(r'\end{tabularx}',r'\end{tabularx}\par')
s=s.replace('这里先固定 $t$。','这里先固定 $t$。').replace('极大点子列 $t_n\\to a$','沿子列有 $t_n\\to a$')
s=once(s,r'''\Block{第七节''',r'''\para{证明定理 1.4 时，开集 $E_k$ 仍按自由同伦类 $c$ 取并。式中的概率是 $\orbmeas{\gamma_c(h)}/\Len{h}(c)$。由引理 6.1，分母既是标记长度，也是分子测度的总质量。}
\Block{第七节''')
s=s.replace(r'\thd{移频算子}',r'\thd{移频算子}').replace('与计数流 $\\ccur$ 的定义域和下标均不同。','下标 $\\pm$ 区分升降方向。')
s+=r'''\Note{第 4 节中 $c$ 表示局部常数，$\Gamma$ 表示周期轨道，$\delta(\theta)$ 表示径向位移。这些符号在各自的证明内定义。正文和图 14 均予保留。}'''
q.write_text(s)
q=d/'p5.tex'
s=q.read_text().replace(r'\renewcommand{\arraystretch}{1.31}',r'\renewcommand{\arraystretch}{1.55}').replace('另三个涉及定义','其余三处涉及定义')
s=s.replace('新增定义 5.3 和 5.4，原引理 5.3 和命题 5.4 相应顺延。','新增定义 5.3 和 5.4，原引理 5.3、命题 5.4 相应顺延。')
s=s.replace('保留两处原引文，此项不影响主定理。','两处原引文均保留。主定理不依赖该应用。')
s=s.replace('工作区先前的 PDF 和 ZIP 原样留存，最新版本见本轮交付。','工作区先前的 PDF 和 ZIP 原样留存，最新版本见本轮交付。')
s+=r"""
\Note{远端提交 \texttt{0da7531fa042da8ac24f65bc9a7fcbfc1e3d6734}。核验依据为 Git 读回和本地独立复编。}
"""
q.write_text(s)

