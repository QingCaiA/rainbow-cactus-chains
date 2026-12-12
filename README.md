# The rainbow triangle chain has threshold $(k^4/\ln k)^{1/3}$ up to constants

[中文说明](README.zh-CN.md) · [Research paper](PAPER.md) · [Theorems and Lean files](CLAIMS.md) · [Prior work](PRIORITY.md) · [Verification log](verification/check.txt)

Let $C$ have the nine edges of the triangles $012$, $234$ and $456$. Write $g(C,k)$ for the least $N$ such that for every $n\ge N$ and every ordered $k$-tuple of nonnegative integers summing to $\binom n2$, some edge-colouring of $K_n$ realizes those counts exactly and avoids a rainbow copy of $C$. A copy is a subgraph, and all nine of its edges must have distinct colours. This is a case of [Wu and Yan, Question 1.5](https://arxiv.org/pdf/2309.05606v1#page=2).

![Three triangles with two distinct junctions, followed by an example with a four-cycle at the first junction.](chain.svg)

**Result.** There is an integer $L>0$ such that for every sufficiently large $k$,

$$
 \frac{1}{L}\left(\frac{k^4}{\ln k}\right)^{1/3}
 < g(C,k) \le 131\left(\frac{k^4}{\ln k}\right)^{1/3}.
$$

The [earlier bound](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/Rainbow/Results.lean#L53) was $100k^{4/3}+1$ from above. The new [two-sided theorem](Rainbow/Results.lean#L77) places this [degeneracy-two graph](Rainbow/Examples.lean#L10) [strictly between the linear and four-thirds scales](Rainbow/Separation.lean#L35). The [supplementary comparison](Supplement/Comparison.lean) strengthens the lower comparison to $k^{5/4}$. For each fixed real $M\ge0$ we eventually have $M k^{5/4}<g(C,k)$ and $M g(C,k)<k^{4/3}$.

This seven-vertex chain has single-vertex junctions. The [five-vertex path square](https://github.com/QingCaiA/rainbow-triangle-trees/tree/154a10f63f0315b2ee85d79184d6afc6b8335e7e) has edge junctions.

* [Same order](Rainbow/Results.lean#L58) for any fixed number of extra cycles of independently prescribed lengths attached at vertex 2, then any fixed forest attached by successive leaves or added as separate components. Use an arbitrary injective relabelling of the chain. [Explicit examples](Rainbow/Examples.lean#L95) have unbounded order as the number of extra cycles varies.
* [Simultaneous upper bound](Rainbow/Results.lean#L9) for all supergraphs of the chain and every graph failing the one-sided forest test. This includes [every longer loose triangle path](Rainbow/Separation.lean#L55). We have no matching lower bound here for loose paths of four or more triangles.
* The upper proof combines a separate account of equal cross-edge payments with a logarithmic reserve of cliques. The lower proof forces one configuration in every realization of a single integer vector with two designated class sizes. [Sections 2 and 4 of the paper](PAPER.md) describe why both sides give the same logarithm.

## Verification

Use Git, Python 3.10 or later and [elan](https://github.com/leanprover/elan). [lean-toolchain](lean-toolchain) selects Lean 4.19.0, commit `6caaee842e94`. [lake-manifest.json](lake-manifest.json) pins [mathlib](https://github.com/leanprover-community/mathlib4/tree/c44e0c8ee63ca166450922a373c7409c5d26b00b) and eight other packages. In a fresh checkout with no package cache, obtain the relevant upstream modules and run the following commands.

~~~sh
lake exe cache get Mathlib.Algebra.BigOperators.Group.Finset.Basic Mathlib.Algebra.BigOperators.Ring.Finset Mathlib.Algebra.Order.BigOperators.Group.Finset Mathlib.Analysis.SpecialFunctions.Log.Basic Mathlib.Analysis.SpecialFunctions.Pow.Real Mathlib.Data.Finset.Card Mathlib.Data.Finset.Max Mathlib.Data.Finset.Prod Mathlib.Data.Finset.Range Mathlib.Data.Finset.Union Mathlib.Data.Fintype.Basic Mathlib.Data.Fintype.Card Mathlib.Data.Nat.Choose.Basic Mathlib.Data.Nat.Find Mathlib.Data.Nat.Log Mathlib.Data.Nat.Sqrt Mathlib.Tactic.Linarith Mathlib.Tactic.Ring
python verify.py
python demo.py
~~~

To reuse the pinned package checkouts and their build products, run `python verify.py --packages PATH_TO_PACKAGES` instead of fetching them. The archived run uses this mode with `--record`. Keep the exact package revisions and clean tracked dependency sources. The project build starts empty in either case.

[verify.py](verify.py) runs Lean serially with warnings as errors. [Audit.lean](Audit.lean) prints the definitions, 287 named public theorem and lemma signatures, individual axiom reports and selected proof terms. Its final check covers all project declarations. [Replay.lean](Replay.lean) checks the declaration table, rejects project axioms, unsafe and partial declarations and replays all project modules in a fresh Lean kernel environment containing only the external imports. External packages are reused at their indicated revisions. The [transcript](verification/check.txt) includes input hashes. The [finite demo](verification/examples.txt) is independent of the proof.

### Five-fourths comparison

The main verification builds 77 modules from scratch. The addendum uses the main library and introduces two more theorems. To check it, provide the same pinned packages and a build of the main library.

~~~sh
lake build Rainbow
python supplement.py
~~~

Alternatively, use `python supplement.py --packages PATH_TO_PACKAGES --build PATH_TO_MAIN_OLEANS` where the second directory contains `Rainbow.olean`. The archived run reused the main development build, compiled the addendum into a new empty directory, audited all declarations and [replayed the combined 78 modules](verification/comparison.txt) from external imports only. Add `--record` to either verification command to regenerate its report. Base input hashes in the two reports agree. [Supplementary audit](Supplement/Audit.lean) · [Combined replay driver](Supplement/Replay.lean)

QingCaiA, 13 December 2026. OpenAI Codex contributed research, formalization, verification, literature review and writing. Code under [MIT](LICENSE), paper and documentation under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). [Attribution and third-party licences](NOTICE.md). No peer review or global priority determination is claimed.
