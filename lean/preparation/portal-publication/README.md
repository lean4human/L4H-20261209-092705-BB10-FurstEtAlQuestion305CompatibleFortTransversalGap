# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Furst et al.’s Question 3.05 on a Strict Gap Between Maximum Nullity and the Fort Transversal Number

## Original statement

    Does there exist a finite simple graph $G$ whose combinatorially symmetric maximum nullity $N(G)$ is strictly smaller than its fort transversal number $T(G)$?

## Source or original work

    Furst, Hutchens, Mitchell, and Zhang, Compatible forts and maximum nullity of a graph (2025), Question 3.05. Deaett, Furst, Hutchens, and Mitchell restate the existence question in arXiv:2611.01102v1, §5, p. 14.

## Definitions and assumptions

    For a finite simple graph $G$ with no connectivity assumption, let $\operatorname{CSym}(G)$ be the real matrices indexed by $V(G)$ such that $a_{ij}\ne 0$ if and only if $i$ and $j$ are adjacent, for every ordered pair $i\ne j$. The diagonal is arbitrary, and the entries $a_{ij}$ and $a_{ji}$ may differ. Set $N(G)=\max_{A\in\operatorname{CSym}(G)}\dim_{\mathbb R}\ker A$.
    
    A fort is a nonempty vertex set $F$ such that $|N_G(v)\cap F|\ne 1$ for every $v\notin F$, where $N_G(v)$ is the open neighborhood of $v$. A collection $\mathcal C$ of forts is compatible if for each distinct $F_1,F_2\in\mathcal C$ and each $x\in F_1\cap F_2$, there is $F_3\in\mathcal C$ with $F_3\subseteq(F_1\cup F_2)\setminus\{x\}$. A transversal of $\mathcal C$ is a vertex set meeting every member. Let $\tau(\mathcal C)$ be its minimum size, and let $T(G)=\max_{\mathcal C}\tau(\mathcal C)$ over compatible collections of forts of $G$.
    
    Equivalently, the Lean target asks for a finite simple graph and one compatible fort collection whose every transversal is larger than the nullity of every matrix in $\operatorname{CSym}(G)$.
