# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bouvel–Fertin–Vialette’s uniform bound question for mixed subsequences

## Original statement

    Fix a positive integer $m$. Consider 321-avoiding permutations $\pi$ of length $km$ with positive $k$ that admit an increasing $k$-root, a partition of the positions into $k$ increasing subsequences of length $m$. A root subsequence is mixed relative to a bipartition of the positions into two increasing subsequences if it meets both sides. Let $t_m(\pi)$ be the minimum number of mixed subsequences over all increasing $k$-roots and all such bipartitions. Let $\mu(m)$ be the supremum of $t_m(\pi)$ over these permutations, with $k$ allowed to vary.
    
    Does there exist a nonnegative integer $C$ such that $\mu(m)\le C$ for every $m\ge 1$?

## Source or original work

    Mathilde Bouvel, Guillaume Fertin, and Stéphane Vialette. Equitable Increasing Decompositions of Permutations. arXiv:2612.05879v1 (3 December 2026). §3.3.3, printed and PDF p. 27, the question defining μ(m) immediately after Example 3.16.

## Definitions and assumptions

    A permutation avoids 321 if no three positions in increasing order have strictly decreasing values. Each subsequence is read in the original position order. The two sides of a bipartition are disjoint and cover all positions. Either side may be empty. The root and the bipartition may be chosen jointly for each feasible instance.
