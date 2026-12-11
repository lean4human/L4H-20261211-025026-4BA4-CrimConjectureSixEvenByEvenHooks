# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Even-by-even hooks and Conway pairs in CRIM (Conjecture 6)

## Original statement

    For every integer partition $\lambda$, including the empty partition, Conjecture 6 asserts that its Conway pair in CRIM is $(0,1)$ if and only if $\lambda$ is an even-by-even hook. Equivalently, the asserted equivalence for each $\lambda$ is
    
    $$
    \operatorname{CP}(\lambda)=(0,1)
    \quad\Longleftrightarrow\quad
    \exists\, r,c\in\mathbb{Z}_{>0}\ \text{both even such that}\
    \lambda=[c,\underbrace{1,\ldots,1}_{r-1}].
    $$
    
    The printed conjecture has a counterexample at the empty partition. The proof of Theorem 17 gives $\operatorname{CP}([\,])=(0,1)$, and every hook has at least one cell. Theorem 19 establishes the equivalence on the family of hooks.

## Source or original work

    Ina Bašić, Eric Gottlieb, and Matjaž Krnc, CRIM: A Natural Game on Integer Partitions, arXiv:2606.16828v1, 15 June 2026, Section 5, Conjecture 6, printed page 18.

## Definitions and assumptions

    A partition is a finite weakly decreasing list of positive integers, with the empty list representing the partition of zero. In CRIM, a move deletes any one row or any one column of the Young diagram and closes the gap. A column move can also be described by conjugating the partition, deleting a row, and conjugating back. The Conway pair is $(G(\lambda),G^{-}(\lambda))$, with the normal-play value first and the misère value second. On a nonterminal position each coordinate is the least nonnegative integer missing from the corresponding option values. The terminal position is the empty partition, with normal-play value $0$ and misère value $1$. The hook with $r$ rows and $c$ columns has first part $c$ followed by $r-1$ parts equal to one. The evenness in the conjecture concerns the full row and column counts, including the corner cell.
