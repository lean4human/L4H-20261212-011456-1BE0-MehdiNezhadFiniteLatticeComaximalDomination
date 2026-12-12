# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The domination number of a finite lattice comaximal graph

## Original statement

    Determine $\gamma(\mathcal{G}(L))$ for every finite lattice $L$ that has at least one nonprime maximal ideal. This is Problem 7.4 of Elham Mehdi-Nezhad’s paper.
    
    Let $C$ be the set of coatoms, the elements immediately below $1$, and let $B(m)=\{v\in V:v\le m\}$. Establish $J(L)=\{x\in L:x\le\bigwedge C\}$, where the empty meet is $1$. If $V$ is empty, prove that $\gamma(\mathcal{G}(L))=0$. Otherwise every coatom is a vertex. Prove that every nonempty $S\subseteq C$ gives a dominating set $S\cup B(\bigwedge S)$ and that some such set has minimum possible size. In particular,
    
    $$
    \gamma(\mathcal{G}(L))=
    \min_{\varnothing\ne S\subseteq C}
    \left(|S|+\left|B\!\left(\bigwedge S\right)\setminus S\right|\right).
    $$
    
    The formula holds for every finite lattice and therefore determines the value throughout Problem 7.4’s class.

## Source or original work

    Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, arXiv:2611.08022v1 (5 November 2026), DOI 10.48550/arXiv.2611.08022. Section 7, Problem 7.4. Section 6 defines the lattice graph and primeness, and Section 1 defines ordinary domination.

## Definitions and assumptions

    Write $1$ for the greatest element of $L$. An ideal is a nonempty down-set closed under finite joins. A maximal ideal is maximal among proper ideals. An ideal $I$ is prime if $x\wedge y\in I$ implies $x\in I$ or $y\in I$. Thus the hypothesis means that some maximal ideal $I$ admits $x,y\in L\setminus I$ with $x\wedge y\in I$.
    
    Let $J(L)$ be the intersection of all maximal ideals, with $J(L)=L$ when the intersection is empty. The reduced comaximal graph $\mathcal{G}(L)$ has vertex set $V=L\setminus(\{1\}\cup J(L))$. Distinct vertices $x,y$ are adjacent if $x\vee y=1$. A dominating set contains each vertex or a neighbor of that vertex. The domination number $\gamma$ is the minimum size of a dominating set.
