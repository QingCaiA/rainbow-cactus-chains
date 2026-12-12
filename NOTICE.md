# Attribution and licences

QingCaiA, *A logarithmic correction for rainbow triangle chains with prescribed colour counts*, 13 December 2026. OpenAI Codex contributed mathematical research, discovery and testing of the arguments, Lean proofs, verification, literature searches, writing and the diagram. No peer review or priority certification is implied.

* The Lean code, scripts and configuration are © 2026 QingCaiA, [MIT](LICENSE).
* The paper, explanatory text, figure and verification reports are © 2026 QingCaiA, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([legal text](https://creativecommons.org/licenses/by/4.0/legalcode.en)). Credit QingCaiA, link [the source](https://github.com/QingCaiA/rainbow-cactus-chains) and licence, and indicate changes.
* External works and packages retain their own terms. No dependency checkout, compiler, package cache, third-party article or third-party repository history is included.

## Proof provenance

The code baseline is QingCaiA's [rainbow-cactus-order at 6e25c99](https://github.com/QingCaiA/rainbow-cactus-order/tree/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233), MIT, © 2026 QingCaiA. Its MIT text is retained verbatim. The [baseline notice](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/NOTICE.md) documents the [friendship](https://github.com/QingCaiA/rainbow-friendship-order/tree/706e1e1bccb0d3ab5ae3b02979e114d9d438e67c), [windmill](https://github.com/QingCaiA/rainbow-windmill-budgets/tree/45f0090aa2c9331c2f289942dd245c82855d8043) and [cycle](https://github.com/QingCaiA/rainbow-cycle-budgets/tree/f1f600d2068642ab07b578e3c26c176befe33749) code in its ancestry. All have the same copyright holder and MIT terms. The present paper explains and modifies the [previous paper's](https://github.com/QingCaiA/rainbow-cactus-order/blob/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233/PAPER.md) arguments under CC BY 4.0. The new contributions and limitations are described in [PRIORITY.md](PRIORITY.md).

The following 51 modules in `Rainbow/` are unchanged proof dependencies. They account for the general threshold and graph interfaces, cuts, peeling, list estimates, rooted cycles, vertex attachments and the original seven-vertex graph and obstruction.

~~~text
AnyBudget Bands Basic BigSpoke Blocks Bouquet Budget Counts Cross Delete
Embed EmbedDefs EmbedGraph EmbedRings Energy Finish Finite Frequency Graph
Grow Guard Incidence ListBound Loads Local Medium ModuleColor Observer Peel
Radial Rank Realize Return Root Rotate Row Screen Simultaneous SmallRow
SplitOne Star ThreeChain Threshold Trail Upper UpperCuts UpperGrowth
UpperPlan UpperPotential UpperSplit Windmill
~~~

These eight modules are adapted. The cap and the auxiliary scale are separated in Double, Prune, MassBound and Roots. Connect and Harmonic expose earlier lemmas for reuse. Fringe and Bundle retain the needed interfaces and omit unused applications.

~~~text
Double Prune MassBound Roots Connect Harmonic Fringe Bundle
~~~

These 17 main modules contain new proofs or applications, including adaptations. Results replaces the old entry point. Reserve adapts UpperGrowth, UpperPotential and Bundle. PacketPlan and Width adapt the cut and sizing arguments. Quotas adapts the distribution argument of Budget. Seed uses the gluing proof of Bouquet. The count of files is separate from any claim of mathematical novelty.

~~~text
Scale Fork Collision Exchange PeelEnds TwoPalettes Parameters Quotas
Forcing Reserve Width PacketPlan Seed Family Examples Results Separation
~~~

The aggregate module and main audit list are regenerated. The main verifier, replay driver, package files and Git text rules are from the baseline. The additional comparison in Supplement/Comparison.lean is new to this project. The supplementary verifier and replay driver adapt those checks to cover Supplement/Comparison.lean as well. The demonstration and diagram are new. The Google DeepMind formalization cited in the literature review is not used as a dependency.


## Dependencies

Lean and Lake packages are external dependencies. No vendored toolchain, dependency source, dependency build cache or third-party formal proof from the literature search is included. [The package manifest](lake-manifest.json) pins all nine package revisions. The package checkouts retain their own license files.

| Dependency | License at the version used |
|---|---|
| Lean 4.19.0 | [Apache 2.0](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSE) and [bundled notices](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSES) |
| mathlib | [Apache 2.0](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/LICENSE) |
| plausible | [Apache 2.0](https://github.com/leanprover-community/plausible/blob/77e08eddc486491d7b9e470926b3dbe50319451a/LICENSE) |
| LeanSearchClient | [Apache 2.0](https://github.com/leanprover-community/LeanSearchClient/blob/25078369972d295301f5a1e53c3e5850cf6d9d4c/LICENSE) |
| importGraph | [Apache 2.0](https://github.com/leanprover-community/import-graph/blob/e6a9f0f5ee3ccf7443a0070f92b62f8db12ae82b/LICENSE) |
| ProofWidgets | [Apache 2.0](https://github.com/leanprover-community/ProofWidgets4/blob/c4919189477c3221e6a204008998b0d724f49904/LICENSE) |
| aesop | [Apache 2.0](https://github.com/leanprover-community/aesop/blob/5d50b08dedd7d69b3d9b3176e0d58a23af228884/LICENSE) |
| Qq | [Apache 2.0](https://github.com/leanprover-community/quote4/blob/fa4f7f15d97591a9cf3aa7724ba371c7fc6dda02/LICENSE) |
| batteries | [Apache 2.0](https://github.com/leanprover-community/batteries/blob/f5d04a9c4973d401c8c92500711518f7c656f034/LICENSE) |
| Cli | [MIT](https://github.com/leanprover/lean4-cli/blob/02dbd02bc00ec4916e99b04b2245b30200e200d0/LICENSE) |
