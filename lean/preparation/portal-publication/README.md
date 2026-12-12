# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reduced comaximal graph domination in finite lattices with a nonprime maximal ideal

## Original statement

    Let $L$ be a finite bounded lattice with at least one nonprime maximal ideal. Determine the ordinary domination number $\gamma(\mathcal{G}(L))$ of its reduced comaximal graph.
    
    The nonprime hypothesis ensures that the reduced vertex set $V$ is nonempty. Let $C$ be the coatoms of $L$ that belong to $V$, where a coatom is an element immediately below $1$. For $m\in L$, set $B(m)=\{v\in V:v\le m\}$. Prove the formula
    
    $$
    \gamma(\mathcal{G}(L))=
    \min_{\varnothing\ne S\subseteq C}
    \left(|S|+\left|B\!\left(\bigwedge S\right)\setminus S\right|\right).
    $$
    
    Show that the displayed minimum is a lower bound for the size of every dominating set. Show that some nonempty $S\subseteq C$ attains this cost and that $S\cup B(\bigwedge S)$ is a dominating set of that size.

## Source or original work

    Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, arXiv:2611.08022v1 (5 November 2026), DOI 10.48550/arXiv.2611.08022. Section Seven, Problem Seven point Four. The opening of Section Six defines the reduced lattice comaximal graph and prime maximal ideals. The graph terminology paragraph in Section One defines ordinary domination.

## Definitions and assumptions

    Write $1$ for the greatest element of $L$. An ideal is a nonempty down-set closed under finite joins. A maximal ideal is maximal among proper ideals. A maximal ideal $I$ is prime if, for all $x,y\in L$, membership $x\wedge y\in I$ implies $x\in I$ or $y\in I$. Thus the hypothesis requires a maximal ideal $I$ and elements $x,y\in L\setminus I$ with $x\wedge y\in I$.
    
    Let $J(L)$ be the intersection of all maximal ideals. If the family of maximal ideals is empty, set $J(L)=L$. The reduced comaximal graph $\mathcal{G}(L)$ has vertex set $V=L\setminus(\{1\}\cup J(L))$. Distinct vertices $x,y$ are adjacent exactly when $x\vee y=1$. A set $D$ of vertices dominates if every vertex outside $D$ has a neighbor in $D$. The domination number $\gamma$ is the minimum cardinality of a dominating set.

## Source attribution

Authors: Elham Mehdi-Nezhad

Location: Section Seven, Problem Seven point Four. The opening of Section Six defines the reduced lattice comaximal graph and prime maximal ideals. The graph terminology paragraph in Section One defines ordinary domination.

Elham Mehdi-Nezhad posed the question and gave the diamond example. Afkhami and Khashyarmanesh studied the lattice comaximal graph. Trureturing proved the attained coatom minimum used to answer the question.

Previous manuscript commit: `e24c8f8b60d38ee4359c19493a539b8fa54909b1`

## 中文题名

含非素极大理想的有限格中约化共极大图的支配数

## 中文题面

设 $L$ 为存在非素极大理想的有限有界格。确定其约化共极大图的普通支配数 $\gamma(\mathcal{G}(L))$。

非素极大理想的存在保证约化顶点集 $V$ 非空。令 $C$ 为 $L$ 中属于 $V$ 的所有余原子组成的集合，其中余原子指被 $1$ 覆盖的元素。对 $m\in L$，记 $B(m)=\{v\in V:v\le m\}$。证明下式。

$$
\gamma(\mathcal{G}(L))=
\min_{\varnothing\ne S\subseteq C}
\left(|S|+\left|B\!\left(\bigwedge S\right)\setminus S\right|\right).
$$

证明式中的最小值是每个支配集基数的下界，并证明存在非空的 $S\subseteq C$ 达到该代价，且 $S\cup B(\bigwedge S)$ 是具有该基数的支配集。

## 中文假设

记 $1$ 为 $L$ 的最大元。理想是对有限并封闭的非空下集，极大理想是在真理想中按包含关系极大的理想。若对任意 $x,y\in L$，由 $x\wedge y\in I$ 都可推出 $x\in I$ 或 $y\in I$，则称极大理想 $I$ 为素理想。因此，题设要求存在一个极大理想 $I$ 及元素 $x,y\in L\setminus I$，使得 $x\wedge y\in I$。

记 $J(L)$ 为所有极大理想的交。若极大理想族为空，约定 $J(L)=L$。约化共极大图 $\mathcal{G}(L)$ 的顶点集为 $V=L\setminus(\{1\}\cup J(L))$。两个不同顶点 $x,y$ 相邻当且仅当 $x\vee y=1$。如果顶点集 $D$ 之外的每个顶点在 $D$ 中都有邻点，则 $D$ 是支配集。支配数 $\gamma$ 是支配集的最小基数。

## 中文来源说明

Elham Mehdi-Nezhad，《交换环共极大图中的支配与极大相交族》，arXiv:2611.08022v1（2026 年 11 月 5 日），DOI 10.48550/arXiv.2611.08022。第七节第四题。第六节开头定义格的约化共极大图与极大理想的素性。第一节的图论术语段落定义普通支配。

## Mathematical value

The least coatom seed cost computes the ordinary domination number from the lattice order. An attaining seed gives a minimum dominating set.

## 中文价值说明

由格的序关系计算余原子种子的最小代价，即得普通支配数。达到最小代价的种子给出一个最小支配集。
