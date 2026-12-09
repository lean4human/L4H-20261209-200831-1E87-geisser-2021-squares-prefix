# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Geißer et al., Squares with three digits, Conjecture 1 (prefix closure)

## Original statement

    For a finite sequence $a=(a_1,\ldots,a_\ell)$ of nonnegative integers, let $N(a)$ be the decimal integer formed by writing a $4$ followed by $a_i$ copies of $9$ for each entry $a_i$ in order, then appending a single $5$.
    
    The conjecture asserts that for every such sequence with $\ell\ge 2$, if every decimal digit of $N(a)^2$ belongs to $\{0,2,5\}$, then every decimal digit of $N(a_1,\ldots,a_{\ell-1})^2$ belongs to $\{0,2,5\}$.

## Source or original work

    Michael Geißer, Theresa Körner, Sascha Kurz, and Anne Zahn, Squares with three digits, arXiv:2112.00444v2, 10 January 2022. §3.3, Conjecture 1, printed p. 26. The sequence notation and the solution condition are on printed p. 25.

## Definitions and assumptions

    A zero entry contributes the block $4$. Each length $\ell\ge 2$ and each choice of nonnegative entries are allowed. The digit condition is set inclusion, so a square may use any subset of $\{0,2,5\}$.
