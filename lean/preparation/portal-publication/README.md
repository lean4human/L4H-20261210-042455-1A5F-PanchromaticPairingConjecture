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
