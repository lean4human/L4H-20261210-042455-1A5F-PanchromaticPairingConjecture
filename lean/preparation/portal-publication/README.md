# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lalou–Mbarek–Skender–Togni conjecture on panchromatic color pairing

## Original statement

    Let $H=(V,E)$ be a finite hypergraph, with vertex set $V$ and a family $E$ of subsets of $V$. A panchromatic $k$-coloring assigns one of $k$ colors to each vertex so that each hyperedge contains every color. It is bipanchromatic if each of the $k$ colors occurs on at least two vertices of $V$. A color is unique if it occurs on exactly one vertex of $V$.
    
    Let $\chi_p(H)$ and $\chi_p^2(H)$ be the largest attainable numbers of colors in a panchromatic and a bipanchromatic coloring, respectively. Let $\alpha_k(H)$ be the minimum number of unique colors over all panchromatic $k$-colorings of $H$.
    
    Does the following equality hold for every such hypergraph?
    
    $$\chi_p^2(H)=\chi_p(H)-\left\lceil\frac{\alpha_{\chi_p(H)}(H)}{2}\right\rceil.$$

## Source or original work

    Mohammed Lalou, Nader Mbarek, Abdallah Skender, and Olivier Togni, Completely Independent Spanning Trees in Split Graphs: Structural Properties and Complexity, arXiv:2512.15486v2 (28 July 2026). §5, Conjecture 1, printed and PDF p. 17. Equation (5.1) is on p. 16.

## Definitions and assumptions

    The equality is asserted whenever the stated extrema are attained. Each maximum is taken over all feasible color counts. The minimum is taken over all panchromatic colorings with exactly $\chi_p(H)$ colors.

## Source attribution

Authors: Mohammed Lalou, Nader Mbarek, Abdallah Skender, Olivier Togni

Location: §5, Conjecture 1, printed and PDF p. 17. Equation (5.1) is on p. 16.

Mohammed Lalou, Nader Mbarek, Abdallah Skender, and Olivier Togni pose Conjecture 1 in §5. TrureTuring gives a Lean refutation via a six-vertex hypergraph with three four-element hyperedges.

Previous manuscript commit: `53f7df3095bda63a4cecc7e162643f71012ecf6c`

## 中文题面

设 $H=(V,E)$ 为有限超图，其中 $V$ 是顶点集，$E$ 是由 $V$ 的子集组成的超边族。全色 $k$-着色给每个顶点赋予 $k$ 种颜色中的一种，使每条超边都含有所有颜色。如果这 $k$ 种颜色中的每一种都在 $V$ 的至少两个顶点上出现，则称该着色为双全色着色。如果某种颜色恰好在 $V$ 的一个顶点上出现，则称它为单现颜色。

记 $\chi_p(H)$ 和 $\chi_p^2(H)$ 分别为全色着色和双全色着色所能达到的最大颜色数。记 $\alpha_k(H)$ 为 $H$ 的所有全色 $k$-着色中单现颜色数的最小值。

是否每个这样的超图都满足下式？

$$\chi_p^2(H)=\chi_p(H)-\left\lceil\frac{\alpha_{\chi_p(H)}(H)}{2}\right\rceil.$$
