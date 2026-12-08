# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s odd-order interval edge-coloring equality question at order 23

## Original statement

    For an integer $n\ge 2$, let $M(n)$ be the greatest span of an interval edge-coloring among all simple graphs with exactly $n$ vertices and at least one edge. Define
    $$
    T(x)=\sum_{j=0}^{\infty}2^{-j}\operatorname{dist}(2^j x,\mathbb Z),\qquad
    D(n)=\lceil nT(1/n)\rceil,\qquad
    W^*(n)=2n-2-D(n).
    $$
    Lin asks which odd orders attain the Takagi upper bound. At order $n=23$, Lemma 3.6 gives $q=\lceil\log_2 23\rceil=5$ and $D(23)=5$, because $23\le 3\cdot 2^{q-2}=24$. Consequently $W^*(23)=39$. Theorem 1.2 gives $38\le M(23)\le39$.
    
    Does the equality
    $$
    M(23)=W^*(23)=39
    $$
    hold? Prove or disprove this equality.

## Source or original work

    Yu-Chia Lin, The Takagi Function and the Maximum Span of Interval Edge-Colorings, arXiv:2612.05310v1, §11 Concluding perspective (printed p. 31). This is the n = 23 instance of the odd-order classification question.

## Definitions and assumptions

    The vertex set has exactly $23$ vertices. Graphs are finite, undirected and simple, with at least one edge. Disconnected graphs and isolated vertices are allowed. For a positive integer span $w$, an interval edge-coloring is a map $c:E(G)\to\{1,\ldots,w\}$ whose image is all of $\{1,\ldots,w\}$. Distinct edges with a common endpoint receive distinct colors. At each nonisolated vertex $v$, the set of colors on incident edges is $\{a_v,a_v+1,\ldots,b_v\}$ for integers $1\le a_v\le b_v\le w$. An isolated vertex has an empty incident palette.
    
    The Lean target uses labeled vertices $\operatorname{Fin}(23)$ and an edge set of increasing endpoint pairs. Its half-open local interval $[\mathrm{first}(v),\mathrm{stop}(v))\cap\mathbb N$ can be empty. The frozen proposition says that $39$ is the greatest element of the set of attainable positive spans.
