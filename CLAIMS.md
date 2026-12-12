# 命题与证明对照表

除特别标注外，新增声明均在 `Rainbow.ChainRate` 命名空间中。论文编号指向 [PAPER.md](PAPER.md)。[逐项声明及核验输出](verification/check.txt)包括每个具名公开定理的类型和公理，主项还另有 `#print` 输出。证明使用有限集上的关系，不要求源图所有可能的标签构成有限类型。

## 定义与量词

| 对象 | Lean 对应物 | 核对要点 |
|---|---|---|
| 宿主与颜色数 | [pairs、mass](Rainbow/Basic.lean) 和 [Matches](Rainbow/Simultaneous.lean) | 宿主为 `Fin n`，颜色为 `Fin k`，染色对称。对角不计入边数，每种颜色的有向边数恰等于配额两倍 |
| 无向子图与最小保证起点 | [Graph.Copy、Graph.Universal](Rainbow/Graph.lean#L16) · [Least、Order](Rainbow/Results.lean#L33) | 仅在目标顶点集要求单射。两边同色则端点对相同或互换。对每个更大或相等阶数及每个合法向量存在实现，起点取 `IsLeast`，不要求配额有序递减 |
| 七点图 | [Graph.Chain、chain_cactus](Rainbow/ThreeChain.lean#L32) · [certificate](Rainbow/Seed.lean#L19) · [chain_degree](Rainbow/Examples.lean#L10) | 继承三次接环构造，新增九边定向证书和退化度恰为二的证明。对每个非空顶点子集验证度至多二的点，另有最小度至少二的见证 |
| 目标图族 | [Petals、Family](Rainbow/Family.lean#L13) · [ForestOver](Rainbow/EmbedDefs.lean) | 任意注入重标号。先只在标号 2 加环，再在任意旧点加叶或增加孤立点。不允许把任意后来加入的点当作下一片环的根 |
| 尺度 | [Regular、regular、formula](Rainbow/Scale.lean) | `rate k` 定义成 $k(k/\ln k)^{1/3}$。证明最终满足正性条件和与 $(k^4/\ln k)^{1/3}$ 的等式 |

## 主结果

| 论文 | 形式声明 | 证明及范围 |
|---|---|---|
| 定理 1 | [chain_order](Rainbow/Results.lean#L77) | 直接以七点图及实数幂写出，$L>0$ 在最终的 $k$ 之前确定，上界为 $131s$ |
| 定理 1 的比较 | [between、chain_between](Rainbow/Separation.lean#L9) | 对任意非负实数 $M$ 和每个充分大的 $k$，对同一个最小阈值同时证明 $Mk<N$ 和 $MN<k^{4/3}$ |
| 补充比较，论文第 8 节 | [above_five_fourths、chain_window](Supplement/Comparison.lean) | 以 $k^{5/4}$ 代替下侧的 $k$，同时保留相对于 $k^{4/3}$ 的严格比较。见[完整合并重放](verification/comparison.txt) |
| 定理 2 | [family_order](Rainbow/Results.lean#L58) · [chain_member](Rainbow/Family.lean#L25) | 双侧同阶，先固定图，再令颜色数增长。证明在最小起点处使用下界向量，避免误用单个阶数的单调性 |
| 定理 2 的显式实例 | [Mixed.build、Mixed.mixed_order](Rainbow/Examples.lean#L60) | 任意 $m$ 及任意前 $m$ 项至少为三的长度序列，给出显式顶点与边、至少 $7+2m$ 个顶点及匹配阶 |
| 定理 3 | [simultaneous](Rainbow/Results.lean#L9) · [obstruction](Rainbow/Results.lean#L50) | 染色先于禁图选择。使用 [chain_free](Rainbow/ThreeChain.lean) 和 [copy_split_one](Rainbow/SplitOne.lean) 两条继承引理，得到更小的统一起点 |
| 定理 3 的长链实例 | [loose、loose_contains、longer](Rainbow/Separation.lean#L42) | 在 $0,\ldots,2m$ 上给出邻接关系。先量化充分大的 $k$，再同时覆盖所有 $m\ge3$。仅上界 |

## 关键证明步骤

| 章节 | 有限论证 | 核心声明 |
|---|---|---|
| 2 | 分开记录整包和留存小团。小团只要能容纳每色一个包的余额就足够 | [Cuts.with_ready、packets_commute](Rainbow/Reserve.lean#L13) |
| 2 | 增长小团的留存量，保持总配额与对数势函数。转入星染色的门槛为 $ku$ | [Cuts.packet_progress、grow_packets、trim_packets、reserve_packets](Rainbow/Reserve.lean#L46) |
| 2 | 整数宽度和起点，补足所有更大阶数 | [width](Rainbow/Width.lean#L8) · [extend_packets、plan](Rainbow/PacketPlan.lean#L8) · 继承 [module_realize](Rainbow/ModuleColor.lean) |
| 3 | 无法接出两片且留一个可用根时，两根不在同一彩虹三角形 | [Fork、rigid、close_fork](Rainbow/Fork.lean#L12) · [no_three](Rainbow/PeelEnds.lean#L11) |
| 3.1 | 在双端列出的颜色计数中使用实际配额 $a$，其余行估计按尺度 $d$ | [double_bound](Rainbow/Double.lean) → [prune](Rainbow/Prune.lean) → [lists_mass](Rainbow/MassBound.lean) → [no_roots](Rainbow/Roots.lean) |
| 3.2 | 只从可用根集合删点，始终按整个宿主的度记账，至多余 $16a$ 行 | [cheap_end、peel_ends](Rainbow/PeelEnds.lean#L29) · [account](Rainbow/TwoPalettes.lean#L13) |
| 4 | 两组邻点间的矩形计数，第一组的高次根必须模仿第二组几乎整行颜色 | [cross_find、disagree](Rainbow/Collision.lean#L7) · [almost_same](Rainbow/Exchange.lean#L8) |
| 4–5 | 调换按根和按叶求和的顺序，用小配额限制模仿次数，得到强迫条件 | [exchange](Rainbow/Exchange.lean#L67) · [Sizes、force_fork](Rainbow/TwoPalettes.lean#L51) |
| 6 | 固定整数参数、向量和逐色上限，连续剥离以后仍然强迫 | [parameters](Rainbow/Parameters.lean#L79) · [distribute_two](Rainbow/Quotas.lean#L6) · [forcing](Rainbow/Forcing.lean#L20) |
| 7 | 在最深层按 234、456、201 的次序放置三片，再固定根接环并逐层接树 | [seed_placed](Rainbow/Seed.lean#L96) · [Petals.place](Rainbow/Family.lean#L64) · [fringe_layers](Rainbow/Fringe.lean) · [place_family、contains_chain](Rainbow/Family.lean#L101) |

[Audit.lean](Audit.lean) 遍历声明表收集传递公理。[Replay.lean](Replay.lean) 拒绝项目公理、部分定义和不安全声明，只合并名称相同且类型和证明等信息一致的重复定理。重放环境仅预载外部包。[verify.py](verify.py) 还核对源文件、导入闭包、工具链、依赖提交及验证前后的输入哈希。示例没有参与定理证明。

## 核验日志定位

| 记录 | 主声明 | 整库公理 | 内核重放 | 验收 |
|---|---|---|---|---|
| 主库 | [精确阶](verification/check.txt#L1606) · [统一上界](verification/check.txt#L1642) | [1,289 项声明](verification/check.txt#L3824) | [77 个模块](verification/check.txt#L3906) | [通过](verification/check.txt#L3991) |
| 主库和补充比较 | [严格比较](verification/comparison.txt#L102) | [1,291 项声明](verification/comparison.txt#L111) | [78 个模块](verification/comparison.txt#L194) | [通过](verification/comparison.txt#L280) |

两份日志的 80 份共同输入逐一比对 SHA-256 一致。主库从空目录构建。补充检查使用已编译主库，在空目录编译附加定理。两次重放都从仅含外部依赖的环境开始，合并重放重新检查了整个主库和附加证明。没有重新构建或重放 Lean 自身和上游依赖。
