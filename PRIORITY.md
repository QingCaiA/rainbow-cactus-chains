# 七点三角形链逐项查新与贡献边界

核查日期为 2026 年 12 月 13 日，北京时间。按公开的题名、摘要、原文和能读取的证明核对。先核对母问题和已知图族，再按得到的指数、具体障碍、两类配额及形式声明复查。

**判断。** 本次未发现更早的同量词定理给出七点链的 $\Theta((k^4/\ln k)^{1/3})$ 阶。最接近的同图结果只给出 $O(k^{4/3})$。本次分别改进上界并给出匹配下界，还允许在指定割点增加任意固定数目的混合长度环及其后的树。数学结果、证明方法和形式化的优先权分别评估，均未确认全球首次。本文没有经过独立同行评审。

## 1　公开问题及日期

1. [Jun Yan，Warwick Combinatorics Seminar](https://warwick.ac.uk/fac/sci/maths/people/staff/yan/distribution_of_colours_in_rainbow_h-free_colourings.pdf#page=31)的封面日期为 2023 年 5 月 19 日。第 3–4 页从连通图给出问题，第 30 页给出退化度二的一般范围，第 31 页明确列出四圈和所有退化度二图的阶问题。这是本次能核实的较早公开报告日期。不能据报告日期确定讲义的第一次上网时间，也未见当时单独点名七点链。
2. [Zhuo Wu、Jun Yan，2023-09-11 提交](https://arxiv.org/abs/2309.05606)。[原文第 2 页定义 1.3、引理 1.4、问题 1.5、定理 1.9](https://arxiv.org/pdf/2309.05606v1#page=2)明确了逐色配额和最小起点的量词。固定简单图，正整数 $k$，所有 $n\ge N$，所有总和为 $\binom n2$ 的非负整数向量，各自存在一种避开彩虹目标图的染色。副本为普通子图。一般界介于线性和三角形尺度。若小图嵌入大图，小图的阈值至少和大图一样大。这一方向不足以把单环下界传给链。[第 4 节，尤其第 9 页三步构造](https://arxiv.org/pdf/2309.05606v1#page=9)已有整团切割和按大小分阶段留存可调空间的技术。
3. [Gyárfás 等，2019-03-11 初稿，2019-07-26 修订](https://arxiv.org/abs/1903.04380)，[Feffer、Fu、Yan，2019-10-30 初稿，2020-08-22 修订](https://arxiv.org/abs/1910.13623)研究 Gallai 染色的颜色分布。[Yan，2023-03-19 单作稿](https://arxiv.org/abs/2303.10748)在 9 月 12 日撤回并与合著工作衔接。此前三角形问题的起源不能用于给七点链子题计龄。

## 2　同一配额模型的最近工作

以下均为 QingCaiA 已公开的项目，按北京时间和固定提交列明。它们提供前作背景和可检查的代码，不能充当独立第三方评议。

| 公开日期与原始材料 | 已有结论 | 对本题的影响 |
|---|---|---|
| 12 月 12 日 [有环伪森林](https://github.com/QingCaiA/rainbow-cycle-budgets/tree/f1f600d2068642ab07b578e3c26c176befe33749) | 每分量至多一环的固定含环图为三角形阶 | 多个环在同一分量相接超出范围。继承剥离、接树、禁点禁色及切割论证 |
| 12 月 12 日 [蝴蝶图](https://github.com/QingCaiA/rainbow-windmill-budgets/tree/45f0090aa2c9331c2f289942dd245c82855d8043)和[全部固定风车](https://github.com/QingCaiA/rainbow-friendship-order/tree/706e1e1bccb0d3ab5ae3b02979e114d9d438e67c) | 两片或多片三角形共一个中心的匹配阶，后者使用短表和星的加权计数 | 七点三叶风车与本链的两个割点结构不同。共点足以发生在同一根，链还要跨过一片三角形 |
| 12 月 12 日 [两片森林划分](https://github.com/QingCaiA/rainbow-degeneracy-two/tree/a07deded2c46a91e369bf4df8b7b286421236b9c)与[极小障碍](https://github.com/QingCaiA/split-obstructions/tree/dba6fbaf930cb03f786b8169257bb1891f3916f7) | 无 Split 时有线性保证。该条件在退化度至多二的至多八点图中都能满足 | 未将 Split 的存在作为任何阶的充分判定。本文统一上界使用的是跨部度上限一的另一条件 |
| 12 月 13 日 [书图](https://github.com/QingCaiA/rainbow-book-quotas/tree/63770dba3aa99f14d206d3d3ae99503dfb4b5ed1)和[五点 2-树](https://github.com/QingCaiA/rainbow-triangle-trees/tree/154a10f63f0315b2ee85d79184d6afc6b8335e7e) | 至少三页书和 $P_5^2$ 为 $k^{4/3}$ 阶。五点路径平方有七条边，相邻三角形共边 | 本文目标是七点九边的 $012,234,456$。五点图结论不会直接回答此题。前作给出的局部色数限制在七点允许九色 |
| 12 月 13 日 [多环仙人掌原结果](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/Rainbow/Results.lean#L53) | 已有任意固定双环和花束的阶。链和风车严格分离。对完全相同的 `Graph.Chain` 证明 $k\ge28$ 时上界 $100k^{4/3}+1$ | 最直接的先例。沿用图、划分、割点冲突和根供给定义。本文改进整包和小团的联合分配并新增双侧匹配结果。渐近改进没有声称沿用 $k\ge28$ 的起效点 |
| 12 月 13 日 [强化有序划分](https://github.com/QingCaiA/rainbow-quota-separations/tree/6eb414e5caa0d1c5fb2df77e5ce1b7cbe0cc10ae) | 存在满足 Split 仍为线性阶的图。额外三角形覆盖整个核会产生障碍 | 七点链只有中间三角形的两个顶点各有额外三角形。旧的线性充分条件不能据此使用。本文超线性下界独立证明 |
| 12 月 13 日 [共点的书图与侧边加页](https://github.com/QingCaiA/rainbow-book-gluing/blob/25b90c5021e0eb97e23fdc9f39512eaf35f11d05/Rainbow/Criterion.lean#L70) | 书图构造、可嵌入条件及局部稠密条件一起给出 $k^{4/3}$ 阶 | 有共同书脊端点的书束和本链的两个割点不同。该定理没有把所有三角形的粘合都归为一种阶 |
| 12 月 13 日 [非相邻端点间多条路径](https://github.com/QingCaiA/rainbow-biclique-quotas/blob/29be077db100d260a7fe0ee16b21e1c094341501/Rainbow/Results.lean#L54) | 三条二边路径是三角形阶，四条起是 $k^{4/3}$ 阶。`all_large` 是统一规避声明，精确阶还使用固定图的下界 | 已核对其[查新](https://github.com/QingCaiA/rainbow-biclique-quotas/blob/29be077db100d260a7fe0ee16b21e1c094341501/PRIORITY.md)和声明。其交换求和处理第三条路径。本文通过两个配额大小限制不同行对同一列的模仿，目标的共享关系不同 |
| 12 月 13 日 [嵌套标记与稠密子图](https://github.com/QingCaiA/rainbow-cone-obstruction/blob/e19cdb01e460b471b49c12adf6e275c7af6a5a81/Rainbow/Obstruction.lean#L13) | 无全邻点且边数至少 $2m-3$ 的子图给出线性上界，适用于较长的路径平方 | 本文的路径有单点交，不同于路径平方。没有用稠密子图条件的逆命题推导下界 |

## 3　数学结果与证明方法分别比较

* **上界。** 旧七点链证明选择整包宽度为一块初始小团的边数。母论文已有按阶段增大留存容量的方法。此处把包宽与初始小团边数分离，用总量 $Nu$ 支持主团最后的星切割，使小团留存量只需达到 $ku$。逐项查了早期标准染色、均匀分配和近期整行方案，未见由同一实现同时得到 $O((k^4/\ln k)^{1/3})$ 上界的先例。旧构造中的两侧无彩虹圈及割点排斥引理不作新主张。
* **下界。** 以同一份合法整数向量指定两组小颜色。先对无可用根的部分把双端列表计数改为按真实小配额收费，再在可用根中只对根删点、始终对全图计度数。两根的分歧若在大量列上出现，将迫使两个全局异色的共点三角形并有一个端点可继续接环。这一反证得到行一致估计，再用较小的逐色上限完成反向计数。根的供给、短表、星形邻域、禁点禁色、对数求和及双计数都有前身。查新未发现先前把这些步骤接成这里的 `force_fork` 或同强度结论。
* **图族与数阶。** 在保留一个可用根后继续接任意固定花束，再逐层接树，是本次强迫结论和以往扩张技术的结合。长链统一上界是包含七点链的直接推论。严格比较来自双侧估计与对数和幂的基本关系，不单列为独立发现。更长的链仅报告已证明的方向。补充稿使用 $k^{5/4}$ 作比较尺度，从本稿的定理独立推出严格比较，无需其他图族的结论。


## 4　外部论文和容易混淆的等价说法

| 最接近的外部资料和初稿日期 | 核对过的差异 |
|---|---|
| [Liu、Lu、Luo，2024-11-13](https://arxiv.org/abs/2411.08475) | 友谊图的反 Ramsey 数控制实际使用多少颜色会强迫目标。这里只知道颜色标签个数还不够，给定同样多的标签可以对应不同直方图 |
| [Chen、Ning，2023-02-02](https://arxiv.org/abs/2302.00851) | 通过最小颜色度找共点或共边三角形。本文允许大的单色星，且不同片之间也禁止重复颜色 |
| [Maezawa、Saito，2025-02-02，定理 2](https://arxiv.org/pdf/2502.00667#page=5) | 研究用色数足够大时一种彩虹禁图性质能否蕴含另一种。特意复查了借此直接转移已知图族阶的可能，未找到可给出本链双侧配额结论的定理 |
| [Böttcher、Kohayakawa、Procacci，2010-07-21](https://arxiv.org/abs/1007.3767)及 [Sudakov、Volec，2015-04-23，定理 7](https://arxiv.org/pdf/1504.06176#page=3) | 局部或全局重复次数受限时的彩虹嵌入。给固定图补孤立点后，相关全局上限为宿主点数的线性规模。本文允许最大颜色类接近 $n^2/k$，主要利用两个较小的颜色组 |
| [Chen、Li，2026-12-01](https://arxiv.org/abs/2612.12595) | 指定长度的互不交奇环，可要求并图全体彩虹。其条件是最小颜色度，环互不交。这里要控制指定交点 |
| [Aharoni 等，2020-07-19](https://arxiv.org/abs/2007.09719)和 [Smith 等，2019-12-26](https://arxiv.org/abs/1912.11906) | 前者从给定奇圈族选边，后者研究奇仙人掌上的强彩虹连通数。仙人掌在这些文献中所起作用不同 |

## 5　公开形式化、代码检索与局限

直接读取 Google DeepMind [formal-papers-2023 的公开提交](https://github.com/google-deepmind/formal-papers-2023/tree/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606)，核对了 [rainbowColorThreshold](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/Defs.lean#L317) 的扩展自然数定义、[general_lower](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/MinDegreeThree.lean#L377) 的一般线性下界、[degen2_threshold_upper](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/DegeneracyTwo.lean#L1408) 的退化度二上界和 [triangle_threshold_theta](https://github.com/google-deepmind/formal-papers-2023/blob/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606/Triangle.lean#L758)。本文直接量化存在自然数最小起点并给出夹逼。没有引入该项目作依赖。先前七点链形式定义和旧上界都已有 Lean 证明。

按公开文件抽查 GitHub 代码索引。`rainbowColorThreshold` 和 `"rainbow H-free"` 限 Lean 分别命中 5、6 个文件，`"colour distribution" "Gallai"` 命中 3 个，均属上述母文形式化。`"triangle chain" "rainbow"` 和 `"cactus" "rainbow" "quota"` 限 Lean 未命中。`"rainbow" "cactus"` 命中两个无关文件，`"rainbow" "SplitOne"` 的两个命中也未给出本题判据。TeX 检索覆盖 `triangle chain`、`triangular snake`、`triangle snake`、`rainbow H-free` 和 `colour distribution` 的组合。`"rainbow H-free"` 限 .v 和 .thy 初查返回 403，稍后重试均无命中。不能用搜索计数保证没有形式化，同一系列的新项目也未稳定进入索引。

对网页、arXiv 全文和书目检索采用英美两种拼写，包含原题、作者、编号、`colour distribution sequence`、`G-sequence`、`prescribed colour class sizes`、`multiplicities`、`rainbow H-free`、`g(H,k)`、`degeneracy two`、`triangular cactus`、`loose triangle path`、`triangle chain`、`triangular snake`、`friendship`、`globally bounded`、`anti-Ramsey`、指数 $5/4$、$4/3$及对数修正，也检索了彩虹禁图、逐色配额、颜色分布、仙人掌、三角形链等中文词。参照[作者主页](https://warwick.ac.uk/fac/sci/maths/people/staff/wu/)的同题资料，交叉查看后续研究。

OpenAlex 对[母文](https://openalex.org/W4386655748)及两篇前序论文的被引列表查询均返回 HTTP 429，Semantic Scholar 查询也返回 429。[OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.48550/arXiv.2309.05606)在本次查询返回空列表，Crossref 的按题名检索没有在前五项中给出同题后继稿。Zenodo 以英文题名中的 `rainbow H-free` 短语查询为空。没有据此推断真实引用数。检索可能漏掉刚上线、未公开、异名或不同语言的成果，学位论文和付费全文也未穷尽。Lean 检查的对象是这里列出的形式命题，它不裁定作者优先权。
