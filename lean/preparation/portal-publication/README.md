# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Realizing the Rado Graph as an Inseparability Graph (Cameron–Vinod Kumar, Remark 10.9)

## Original statement

    Does there exist a countable topological space $X$ whose inseparability graph $\operatorname{Ins}(X)$ is isomorphic to the Rado graph?
    
    The vertex set of $\operatorname{Ins}(X)$ is all of $X$. Distinct points $x,y\in X$ are adjacent exactly when $U\cap V\ne\varnothing$ for every neighbourhood $U$ of $x$ and every neighbourhood $V$ of $y$.

## Source or original work

    Peter J. Cameron and Vinod Kumar P. B., Graphs on topological spaces, arXiv:2610.14783v1 (10 October 2026), DOI 10.48550/arXiv.2610.14783. §10.2, Remark 10.9, p. 31 (printed and PDF), final sentence. Definition 3.1(ii) is on p. 7.

## Definitions and assumptions

    The question allows any topology on the countable carrier. A space witnessing the isomorphism is countably infinite, so transporting its topology along a bijection lets the Lean formulation use $\mathbb{N}$ as the carrier. In the binary presentation of the Rado graph, for $m<n$ the vertices $m$ and $n$ are adjacent exactly when the bit of $n$ at position $m$ is $1$, with position $0$ at the least significant bit.
