# A logarithmic correction for rainbow triangle chains with prescribed colour counts

QingCaiA · 13 December 2026  
Research and formalization with OpenAI Codex · [Statement index](CLAIMS.md) · [Priority review](PRIORITY.md)

## 1. Result

Write $C$ for the graph on $0,\ldots,6$ whose edges are the edges of the three triangles on $012,234,456$. Adjacent triangles share a vertex. The middle triangle has two distinct cut vertices. The [formal graph](Rainbow/ThreeChain.lean) is unchanged from the [earlier cactus paper](https://github.com/QingCaiA/rainbow-cactus-order/tree/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233). See also the [nine-edge certificate](Rainbow/Seed.lean) and the [degeneracy-two proof](Rainbow/Examples.lean).

![The chain, then the chain with a four-cycle at 2](chain.svg)

For a fixed finite simple graph $H$ let $g(H,k)$ be the least starting order $N$ such that at **each** $n\ge N$, for **each** ordered vector of $k$ nonnegative integers of sum $\binom n2$, there is an edge-colouring of $K_n$ with these exact multiplicities and no rainbow copy of $H$. An empty set of starting orders gives infinity. Copies need not be induced. Every pair of distinct edges in the entire copy must have different colours. This is [Wu and Yan, Definition 1.3 and Question 1.5](https://arxiv.org/pdf/2309.05606v1#page=2).

Put $q=(k/\ln k)^{1/3}$ and $s=kq=(k^4/\ln k)^{1/3}$. All asymptotic statements concern $k\to\infty$.

**Theorem 1.** For some positive integer $L$ and every sufficiently large $k$,

$$
 s/L < g(C,k) \le 131s .
$$

In particular, for every real $M\ge0$, eventually $Mk < g(C,k)$ and $M g(C,k)< k^{4/3}$. See [chain_order](Rainbow/Results.lean) and [chain_between](Rainbow/Separation.lean). The earlier upper bound was $100k^{4/3}+1$. The new lower bound and the improvement of the upper bound are both needed to identify the order.

**Theorem 2.** The same estimates, with a graph-dependent $L$, hold after attaching any fixed finite collection of simple cycles at vertex 2, all other vertices of each cycle fresh, and then adjoining any fixed forest by successively introducing isolated vertices or leaves. Each new leaf can use any old parent. The cycle lengths are independent and at least three. Relabelling is allowed. See [Family](Rainbow/Family.lean), [family_order](Rainbow/Results.lean) and [mixed_order](Rainbow/Examples.lean).

**Theorem 3.** The upper bound holds uniformly for all targets containing $C$ and all targets failing the following test. Partition into two induced forests such that on one specified side each vertex has at most one neighbour on the other side. In particular, chains with triangles on $2i,2i+1,2i+2$ for $0\le i<m$, $m\ge3$, have this common upper bound. The proof supplies a simultaneous colouring at each $n\ge130s$. See [simultaneous and obstruction](Rainbow/Results.lean) and [longer](Rainbow/Separation.lean).

## 2. Paying for the cross edges

[Wu and Yan, Section 4](https://arxiv.org/pdf/2309.05606v1#page=7) use monochromatic cuts and reserved cliques. The earlier [cactus construction](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/PAPER.md) also keeps a set $Y$ so each outside vertex sees $Y$ in one colour. We keep that geometry and change the budget. A packet is a payment of $u=|Y|$ edges in one colour. The outside cut plan and the packet account must be filled together. The reserve of internal clique edges need only grow to $ku$ before we combine the accounts.

Write $e(x)=\binom x2$. Choose

$$
 r=\lfloor 16q\rfloor,\qquad u=\lfloor k/r\rfloor+1,\qquad N=8kr,\qquad E=kr^2 .
$$

For large $k$, $q\ge512$ and $1\le\ln k\le q$, using $(\ln k)^4\le k$ eventually. Thus $15q\le r\le16q$ and $\ln k\le4\ln q$. The [integer estimates](Rainbow/Width.lean) give

$$
 64\le r,\quad r^2\le k,\quad 128u\le r^2\ln r,\quad
 k^2\le Nu\le (kr)^2,\quad k e(u)< e(N+u),\quad N+u\le 130s.
$$

For instance $ur\le2k$ and $r^3\ln r\ge 15^3 q^3(\ln k)/4$ give the logarithmic inequality. The price of $Y$ is affordable since $k\le r^4$ and $u^2\le4kr^2$.

A **ready** collection of total capacity $C_0$ can realize every histogram of that total by its prescribed internal cut plans. We use the inherited [cut lemmas](Rainbow/UpperCuts.lean). A collection of $k$ cliques of order $r$ is ready. Adjoining a clique of order $t$ preserves readiness if $kt\le C_0$ or $k^2\le C_0$, by peeling monochromatic stars. A monochromatic join between two planned cliques preserves the absence of rainbow cycles.

If $C_0\ge ku$, a ready collection plus $N$ packets realizes every histogram of total $C_0+Nu$. While a packet is outstanding some balance can pay $u$. What remains after all packets has total $C_0$. Consequently, once the internal reserve reaches $ku$, the combined capacity is at least $k^2$, and the remaining outside clique can be finished with stars. This is the key change in [with_ready and grow_packets](Rainbow/Reserve.lean).

### Building the internal reserve

Start with an outside clique of size $N$ and balances totalling $e(N)+Nu$. Split off $k$ cliques of size $r$ by monochromatic cuts. The unsplit clique after each step has size $y\ge7kr$, so $kyr<e(y)$ and some colour pays $yr$. Keep the small cliques unfilled. Let $x$ denote the current large order and $C_0$ the capacity already reserved within the separated cliques. The total remaining balance is $e(x)+C_0+Nu$.

At $x=7kr$, the total of balances at least $E$ is at least $17(kr)^2$ by subtracting at most $kE$ from the total. Spend colours in $[N,E)$ on stars until no such balance remains. This preserves the large total and hence $x\ge4kr$ since $Nu\le(kr)^2$. Record this order as $X$.

Until $C_0\ge ku$ maintain the gap in balances and the potential inequality

$$
 E(\ln X-\ln x)\le16 C_0.
$$

If $x<16k$ or $e(x)\le kN$, then $x^2\le64k^2r$, so $x^4 r\le X^4$. The potential and $128u\le r^2\ln r$ imply $C_0\ge ku$ already. Otherwise a balance of at least $E$ exists by the gap and the total. The inherited [splitSize](Rainbow/UpperSplit.lean) gives $x=y+t$, $2\le t\le e(r)$, a payable cut $yt$ with $E\le4ty$, and the same gap afterwards. In brief, choose the greatest $t\le e(r)$ affordable from $E$ if the balance is at least $2E$, and from the full balance otherwise. The new clique fits the original reserve since $kt\le ke(r)$. The [logarithmic increment](Rainbow/UpperPotential.lean) satisfies

$$
 E(\ln x-\ln y)\le E t/y\le4t^2\le16 e(t).
$$

This proves the induction. The packet account stays untouched until the joint finishing step. All the bound and gap arguments, including the extra $Nu$ in the balance total, are in [Reserve](Rainbow/Reserve.lean).

For $n\ge N+u$ pay for the monochromatic clique $Y$ first. To extend the outside solution from $x$ to $x+1$, one colour can afford $x+u$ by averaging since $x\ge N>2k$. Use $x$ on a star and $u$ on its row into $Y$. This gives [plan](Rainbow/PacketPlan.lean) and the inherited [module_realize](Rainbow/ModuleColor.lean) realizes the histogram.

Every rainbow triangle must have precisely one vertex in $Y$. If two such triangles in a single rainbow copy share just a vertex, that vertex must lie in $Y$, since otherwise two edges at it go to $Y$ in the same colour. The middle triangle of $C$ would have both 2 and 4 in $Y$. This is the earlier [chain_free](Rainbow/ThreeChain.lean) obstruction. More generally, the preimages of the two sides satisfy [SplitOne](Rainbow/SplitOne.lean). Rounding the starting order up yields $131s$.


## 3. Local forcing and available roots

The rest of the paper proves the lower bound. Fix an integer $h\ge3$ and a symmetric colouring $c$ on a finite set $S$. Ignore the diagonal. Write $c_{xy}=c(x,y)$. For a palette $D$, let $N_D(v)$ be the neighbours of $v$ in $S$ joined in $D$, and let $m_D(S)=\sum_{v\in S}|N_D(v)|$. Thus $m$ counts **ordered** edges. All global caps below count **unordered** edges.

A vertex $w$ is available if, for every choice of at most $h$ forbidden vertices other than $w$ and at most $h$ forbidden colours, there exists a rainbow cycle rooted at $w$ of any subsequently specified length from 3 to $h$ avoiding those exclusions. Let $R$ be the set of available vertices. The property passes from a subset to the full host. See [RootSupply](Rainbow/Root.lean) and [supply_mono](Rainbow/Roots.lean).

A [fork](Rainbow/Fork.lean) consists of an available $w$, a rainbow triangle $wyz$, and a rainbow triangle through $y$ avoiding $w,z$ and all three colours of $wyz$. No availability is required at $y$. From a fork we can attach at least one further triangle at $w$ and retain enough freedom for Theorem 2 if $h$ was large enough. If no fork exists, then

$$
 \text{no rainbow triangle has two vertices in }R. \tag{1}
$$

Indeed, availability at the second vertex supplies the other triangle through it. We use (1) together with the full no-fork assumption.

### 3.1. A refinement of the earlier list estimate

Suppose each colour occurs at most $A$ times and each colour of $D$ occurs at most $a$ times. Introduce a second integer $d$ such that

$$
 1\le a\le d\le A\le d^2,\qquad n\le d^2,\qquad n^2 a\le d^4,\qquad n=|S|.
$$

If there are no available vertices, then

$$
 m_D(S)\le Q_h d^2+T_h A(1+\ln n). \tag{2}
$$

Here $Q_h$ and $T_h$ are respectively `quadratic (rootRate h)` and `logarithmic (rootRate h)` in [no_roots](Rainbow/Roots.lean). We use Lean's convention $\ln 0=0$ for the empty set. The constants come from the [previous cactus proof, Sections 2–3](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/PAPER.md). That proof used $a=d$ and $n^2\le d^3$. Using the true cap $a$ in just one term is essential here.

To detail the change, the failure of supply at each vertex yields its own bounded colour list. The inherited [block_lists](Rainbow/Roots.lean) bounds exceptions both at a fixed root and among the leaves of any fixed monochromatic star. Its [row](Rainbow/SmallRow.lean), [screening](Rainbow/Screen.lean), [band](Rainbow/Bands.lean) and [weighted](Rainbow/MassBound.lean) estimates can all use $d$ for the small-colour cap. In [prune](Rainbow/Prune.lean) the frequent-colour discard needs only $n\le d^2$. For the edges whose colour appears on the lists of **both** endpoints, a colour on $m$ lists contributes at most $e=\min(m^2,2a)$ ordered edges. We have $ne\le 2d^2m$. For $nm\le d^2$ use $m^2$. Otherwise $d^2na\le n^2ma\le d^4m$ and we use $2a$. Summing over colours and using the list-length bound gives the required quadratic term. See [double_bound](Rainbow/Double.lean). The repository includes the entire resulting proof of (2).

### 3.2. Charging all but a small set of available roots

Assume that there is no fork. Write $b$ for a further integer and suppose in addition that $n\le A$, $d^2\le4ba$ and $A(1+\ln n)\le ba$. Then there is $U\subseteq R$ with

$$
 |U|\le16a,\qquad
 m_D(S)\le (K_h-2560)ba+2\sum_{v\in U}|N_D(v)|,\qquad
 K_h=4Q_h+T_h+3000. \tag{3}
$$

For the proof let $T\subseteq R$ with $|T|>16a$. By (1) and the inherited [big_star](Rainbow/Star.lean) with length 3 and no forbidden colours, there is a star centred at $v\in T$ of colour $i$ with leaf set $Z$ in $T$ of size $>|T|/8$. Hence $i\notin D$. For each $y\in N_D(v)$, (1) forces every edge from $y$ to $Z$ to have colour $c_{vy}$ or $i$. At most $a$ of them have the former colour. Counting the latter over all $y$ costs at most $2A$, so

$$
 |N_D(v)| (|Z|-a)\le 2A,\qquad |T|\,|N_D(v)|\le32 A .
$$

Remove $v$ from $T$ and repeat, always counting its degree into the original $S$. The inequality $1/t\le\ln t-\ln(t-1)$ controls the sum of these degrees by $32A(1+\ln n)$. This is [peel_ends](Rainbow/PeelEnds.lean). Inside $S\setminus R$ there are no available vertices relative even to that set. Apply (2) there, and charge each edge incident to $R$ at most twice to the full host degrees. This gives [account](Rainbow/TwoPalettes.lean), with slack in (3).

## 4. Comparing two palettes

Take a medium palette $B$ of cap $b$ and a smaller palette $D$ of cap $a\le b$. Assume $A\le b^2$. Still suppose there is no fork. Put

$$
 T=\{w\in R: |N_B(w)|>16b\}.
$$

The crucial implication is

$$
 |T|>2a\quad\Longrightarrow\quad |N_D(v)|\le80b\quad\text{for every }v\in R. \tag{4}
$$

Fix $v\in R$ and $w\in T$. We show that all but at most $40b$ vertices $y\in N_D(v)$ satisfy $y\ne w$ and $c_{wy}=c_{vy}$. The case $v=w$ is immediate. Call $y$ useful if, given any four forbidden vertices and four forbidden colours (or fewer), some $x\in N_D(v)$ avoids the vertices, and $c_{vx},c_{yx}$ are different and both avoid the colours. The inherited [bridge_bad](Rainbow/Connect.lean) at parameter 4 with the looser cap $b$ gives at most $9+18b$ failures. Its proof assigns each failed $y$ a blocking pair of sets. Testing another failed $x$ in both directions leaves the joining colour on both lists except for bounded exceptions. The [two-sided list estimate](Rainbow/ListBound.lean) bounds the number of failures.

Put $i=c_{vw}$. At most $b$ leaves have $c_{vy}=i$. Every remaining useful leaf failing the desired equality satisfies $c_{wy}=i$ by (1). Denote their set by $Y$. We show $|Y|\le8b$. Otherwise put $Z=N_B(w)$ and select a pair $y\in Y,z\in Z$ as follows.

* For each $y$ discard $z=y,v$, the edges with $c_{yz}=c_{vy}$, and those with $c_{wz}\in\{c_{vy},i\}$. This costs at most $6b$ choices per row. For the last colour the restriction $z\in Z$ matters.
* For each $z$ discard the $y$ with $c_{yz}=c_{wz}$. This costs at most $b$ per column.
* Discard every remaining pair with $c_{yz}=i$. This costs at most $2A$ over the rectangle.

Since $|Y|>8b$, $|Z|>16b$ and $A\le b^2$, fewer than $|Y||Z|$ pairs have been discarded. For a surviving pair, $wyz$ is rainbow and none of its colours equals $c_{vy}$. Usefulness at $y$ gives $x$ outside $w,y,z$ avoiding all four colours on the two new edges. Then $yvx$ completes a fork. This contradiction proves the bound on $Y$. See [disagree](Rainbow/Collision.lean) and [close_fork](Rainbow/Fork.lean).

Now $9+18b+b+8b\le40b$. Sum the agreement count over $w\in T$. At fixed $y$ there are at most $a$ possible $w$, since they must use the actual colour $c_{vy}$. Hence

$$
 |T|\,|N_D(v)|\le a|N_D(v)|+40b|T|,
$$

which proves (4). This final count in [exchange](Rainbow/Exchange.lean) needs the smaller cap $a$.


## 5. A finite sufficient condition

The [Sizes certificate](Rainbow/TwoPalettes.lean) requires the following integer inequalities, together with the logarithmic inequality.

$$
\begin{aligned}
 1&\le a\le\min(b,d),\qquad \max(b,d,n)\le A\le\min(b^2,d^2),\\
 n^2 b&\le b^4,\qquad n^2 a\le d^4,\qquad d^2\le4ba,\qquad an\le b^2,\\
 A(1+\ln n)&\le ba .
\end{aligned}
$$

Under those hypotheses, the two inequalities

$$
 m_B(S)>K_h b^2,\qquad m_D(S)>K_h ba \tag{5}
$$

force a fork. Indeed, if $|T|\le2a$, apply (3) to $B$ with both its actual cap and its auxiliary scale equal to $b$. The at most $16b$ unpaid vertices have total $B$-degree at most $16b\cdot16b+2an$, contradicting the first inequality in (5). If $|T|>2a$, apply (3) to $D$ with auxiliary scale $d$. Now (4) bounds the unpaid sum by $16a\cdot80b$, contradicting the second inequality in (5). This is [force_fork](Rainbow/TwoPalettes.lean).

The roles of the two palettes differ. The first forces many vertices of high degree among the available roots. The second makes it impossible for all those vertices to reproduce the same small colours at a fixed collection of leaves. The individual choices of vertices and of excluded colours can depend on the colouring.

## 6. Choosing one exact vector

Fix $h\ge14$. Define

$$
 H_0=K_h+160h^3,\qquad P=8(H_0+1),\qquad L=16P^2 .
$$

For all sufficiently large $k$ take

$$
 n=\lfloor s/L\rfloor,\quad b=\lfloor k/P\rfloor,\quad
 a=\lceil q^2\ln k\rceil,\quad d=\lfloor\sqrt{ba}\rfloor+1,\quad
 A=\lfloor n^2/k\rfloor+1.
$$

In [parameters](Rainbow/Parameters.lean) we require $q\ge2L$ and the eventual regularity from [Scale](Rainbow/Scale.lean). Then $n\ge2k$, $k\le2Pb$, $H_0b<\lfloor k/4\rfloor$, $aq\le2k$ and $4n\le bq$. These imply $a\le b$, $an\le b^2$, $n^2\le b^2 a$ and $n^2a\le d^4$. Also $Ak\le2n^2$, $n\le k^2$ and $q^2\ln k\le a$ imply $A(1+\ln n)\le ba$. The integer proof checks the full certificate, including the lower bounds on $A$.

Choose $\lfloor k/2\rfloor$ labels and give $\lfloor k/4\rfloor$ of them quota $a$ each, forming $D$. Give each of the others quota $b$, forming $B$. Distribute the remaining edges as evenly as possible over the remaining labels. [distribute_two](Rainbow/Quotas.lean) verifies the sum, integrality and all caps. The vector is realizable by [any_budget](Rainbow/AnyBudget.lean). In **every** realization, the two ordered masses are at least $2\lfloor k/4\rfloor b$ and $2\lfloor k/4\rfloor a$ respectively.

We first make $h$ peeling rounds, in each retaining vertices with more than $2h$ colours among the current vertices. The old [peel](Rainbow/Peel.lean) and [layer_mass](Rainbow/Embed.lean) estimates bound the total losses in the two masses by $40h^3b^2$ and $40h^3d^2\le160h^3ba$. The certificate restricts to the remaining set. Thus (5) still holds, and [forcing](Rainbow/Forcing.lean) supplies a fork in that deepest layer. The vector was fixed before the colouring and before the graph of the allowed size was specified.

## 7. Placing the graph

Take $h=2|V(H)|+14$. Put $w,y,z$ at labels 2, 4, 3. The second triangle in the fork supplies the cycle 456, with fresh vertices 5, 6. Availability at 2 supplies the cycle 201. It avoids the other occupied vertices and the six used colours. This gives a rainbow copy of the original chain with the image of 2 still available. The details, including the edge orientations within each triangle, are in [seed_placed](Rainbow/Seed.lean).

Use [extend_petal](Rainbow/Bouquet.lean) repeatedly at the same vertex, avoiding all previously used vertices except that root and all previously used colours. A petal of length $\ell$ contributes $\ell-1$ new vertices and $\ell$ edges. The bound of twice the vertex count on the edge count suffices at every step. For tree attachments, each new vertex can move one layer out, using the colour degree guaranteed by peeling. See [Petals.place and place_family](Rainbow/Family.lean) and [fringe_layers](Rainbow/Fringe.lean). The final conversion to undirected copies checks both endpoint orders. The proof also treats isolated vertices.

At $n=\lfloor s/L\rfloor$ the specific vector forces the graph in every realization. Thus any admissible starting order must exceed $\lfloor s/L\rfloor$, giving the strict real lower bound. Every such graph contains $C$, so Section 2 supplies the upper bound. Existence of a least order follows by well-ordering. No assumption that feasibility at one order persists to the next is used.

Finally, $q\ge\ln k$ eventually and $s^3\ln k=k^4$. Applying these identities to both estimates proves [between](Rainbow/Separation.lean). The lower bound in this paper does not address four or more triangles in a loose path with all successive junctions different. Attaching many petals to the **same** junction retains the order by the argument above. Classifying all block trees or arbitrary subdivisions of the middle triangle remains open here.

## 8. A sharper comparison

The [supplement](Supplement/Comparison.lean) proves that the lower comparison in Theorem 1 can be strengthened to $Mk^{5/4}<g(C,k)$. It also works for every target in Theorem 2. Indeed $k/(\ln k)^4$ tends to infinity. For each fixed $M\ge0$ and the corresponding divisor $L$, eventually

$$
 (ML)^{12}(\ln k)^4\le k .
$$

Multiplying by $k^{15}$ and using $s^{12}(\ln k)^4=k^{16}$ gives $Mk^{5/4}\le s/L$. The strict inequality follows from the lower estimate. The same least threshold satisfies the upper comparison by uniqueness. This deduction needs no assumption on the threshold of any other graph.

[Formal declarations](CLAIMS.md) · [Sources and attribution](NOTICE.md) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
