# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum arc count for digraphs requiring the nonsymmetric strong spectral property (Koljančić–Oblak, Problem 1.8)

## Original statement

    At each positive order $n$, consider the directed graphs whose arc sets force the nonsymmetric strong spectral property for every real matrix with exactly that support. Must every such graph have at least $2n-1$ arcs, with some such graph on the same $n$ vertices attaining exactly $2n-1$?

## Source or original work

    Arav et al., Advances on similarity via transversal intersection of manifolds, Problem 6.2, is the earlier source cited by Sara Koljančić and Polona Oblak. Their equivalent digraph formulation is Problem 1.8 in §1.2 of arXiv:2604.21552v1, PDF p. 5 and journal p. 759. Their Problem 2.9 first question restricts to strongly connected digraphs, a condition already forced by Theorem 2.4(A).

## Definitions and assumptions

    Label the $n\ge 1$ vertices by $1,\ldots,n$. An arc set $E$ consists of ordered pairs, including permitted loops, with each pair counted once. A matrix $A$ has exact support $E$ when $A_{ij}\ne0$ if and only if $(i,j)\in E$. Each arc weight can be any nonzero real number. The matrix $A$ has the property if every real $n\times n$ matrix $X$ satisfying $A_{ij}X_{ij}=0$ for all $i,j$ and $AX^{\mathsf T}-X^{\mathsf T}A=0$ equals the zero matrix.
