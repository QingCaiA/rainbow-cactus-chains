# 七顶点三角形链的彩虹禁图配额阈值

[论文与证明](PAPER.md) · [定理索引](CLAIMS.md) · [查新报告](PRIORITY.md) · [核验记录](verification/check.txt) · [English](README.md)

**七点链的精确增长阶为 $\Theta((k^4/\ln k)^{1/3})$。** 此图由三角形 $012,234,456$ 组成，前后两片分别在 2、4 接到中间三角形上。全图七点九边，退化度恰为二。这里相邻两片只共一个点。五点路径平方 $P_5^2$ 的相邻三角形共边，已有不同的[阈值结论](https://github.com/QingCaiA/rainbow-triangle-trees/tree/154a10f63f0315b2ee85d79184d6afc6b8335e7e)。

![左图为七点三角形链。右图在割点 2 多接一个四边形。](chain.svg)

## 解决了哪一部分

给定简单图 $H$ 和正整数 $k$。设 $g(H,k)$ 是最小的 $N$，使得对于每个 $n\ge N$、每组和为 $\binom n2$ 的 $k$ 个有编号的非负整数，都存在完全图 $K_n$ 的一种边染色，逐色精确满足配额，并且没有彩虹 $H$。允许配额为零，允许副本顶点间有额外边。彩虹要求整份副本的边色互异，包括不同环上的边。若无有限起点则记为无穷。见 [Wu 与 Yan，定义 1.3、问题 1.5](https://arxiv.org/pdf/2309.05606v1#page=2)。

写 $s(k)=(k^4/\ln k)^{1/3}$。[前作](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/Rainbow/Results.lean#L53)给出七点链的 $100k^{4/3}+1$ 上界，留下了精确阶问题。本文证明存在正整数 $L$，使所有充分大的 $k$ 满足

$$
 s(k)/L < g(C,k) \le 131\,s(k).
$$

[主定理](Rainbow/Results.lean#L77)直接用前作的 `Graph.Chain` 和 `Graph.Universal`。进一步，[严格比较](Rainbow/Separation.lean#L35)证明对任意固定实数 $M\ge0$，充分大的 $k$ 同时满足

$$
 Mk < g(C,k),\qquad M\,g(C,k)<k^{4/3}.
$$

[补充定理](Supplement/Comparison.lean)把左侧加强为 $Mk^{5/4}<g(C,k)$，两条严格不等式仍对同一个最小阈值成立。这给出了一个严格介于 $k^{5/4}$ 阶和 $k^{4/3}$ 阶之间的例子。因而仅按线性阶、$k^{4/3}$ 阶和三角形阶划分图族会漏掉本例。文中没有预设增长阶只有有限种。

## 能推广到哪些图

| 目标 | 证明范围 | Lean |
|---|---|---|
| 七点链 | 双侧匹配，且退化度恰为二 | [chain_order](Rainbow/Results.lean#L77) · [chain_degree](Rainbow/Examples.lean#L10) |
| 在 2 号点继续接环 | 任意固定环数，各环长独立且至少为三。新增环只共享该点，阈值仍为 $s(k)$ 阶 | [mixed_order](Rainbow/Examples.lean#L95) |
| 上一行再接树 | 可以反复向任意旧点接叶，也可以有额外的树分量。允许重标号，仍为同阶 | [family_order](Rainbow/Results.lean#L58) |
| 沿路径继续接三角形，每次使用下一个割点 | 对所有 $m\ge3$，同一起效点、同一上界 $131s(k)$。这里没有给 $m\ge4$ 匹配下界 | [longer](Rainbow/Separation.lean#L55) |
| 含七点链的图，或不能划分成两片诱导森林且指定一侧每点至多一个跨部邻点的图 | 同一上界。每份配额的一次构造可同时避开这些图 | [simultaneous](Rainbow/Results.lean#L9) · [obstruction](Rainbow/Results.lean#L50) |

只在同一割点反复接环，和沿路径不断增加新的割点，是两种不同的推广。任意中间环长、任意仙人掌块树、一切退化度二图的分类和最佳常数仍未解决。

## 对数因子从哪里来

* **上界。** 留出一组顶点 $Y$，每个外点到 $Y$ 的整行边同色。把每行的 $u=|Y|$ 条边当作整包，另外用分层切割留出小团，吸收整包分配的余数。关键是小团内部总容量达到 $ku$ 就可以合并两笔预算。取 $r$ 约为 $16(k/\ln k)^{1/3}$，令 $u=\lfloor k/r\rfloor+1$，就能把所有配额精确付清。每个彩虹三角形恰有一个点在 $Y$ 内。七点链若全体彩虹，两个割点就必须同时在 $Y$ 内，与中间三角形冲突。
* **下界。** 同一份配额留出两组颜色，第一组每色约有常数倍的 $k$ 条边，第二组每色约有 $k^{2/3}(\ln k)^{1/3}$ 条边。先找在删去有界个顶点和颜色后仍可按指定长度接环的根。若拼不出所需的两片三角形和一个可继续接环的根，第一组会迫使许多根在第二组的同一批邻点上重复使用相同颜色。第二组的逐色上限不允许这些重复。有限计数见 [exchange](Rainbow/Exchange.lean#L67) 和 [force_fork](Rainbow/TwoPalettes.lean#L66)。
* **量词。** [强迫向量](Rainbow/Forcing.lean#L20)本身可实现，每一种实现都包含所需结构。对固定图，在一个特定阶数构造失败配额就足以排除所有更小的起点。上界则实际覆盖从起点开始的全部阶数。

## 复核与许可

[复现命令](README.md#verification)固定 Lean 4.19.0 和九份外部依赖。主声明、逐项公理与独立内核重放见 [Audit.lean](Audit.lean)、[Replay.lean](Replay.lean) 及 [check.txt](verification/check.txt)。主库从空目录编译 77 个模块，补充比较复用已编译主库后另行编译。[合并核验](verification/comparison.txt)覆盖 78 个模块、1,291 项不同声明，其中 1,006 项是定理声明。只预载外部依赖的环境重放了全部项目声明。[小例子](verification/examples.txt)供独立检查标号和配额，所有证明都不调用它。

QingCaiA 发布，OpenAI Codex 参与研究、形式化、验证、查新和写作。代码 MIT，论文、图示及说明 CC BY 4.0。[来源与许可](NOTICE.md)列明复用范围。未经同行评审，数学结论、方法与首次形式化的全球优先权均未确认。
