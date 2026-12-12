# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Clergyman’s Conjecture for anti-nacci sequences

## Original statement

    For every integer $k\ge 2$, construct the anti-nacci sequence by the following procedure on the positive integers. In round $n$, choose the $k$ smallest positive integers still unused, in increasing order. Mark the chosen integers and their sum as used, and let $X_n$ be that sum. If $Y=(Y_j)_{j\ge 1}$ lists the chosen integers in order, then $X$ and $Y$ are complementary increasing sequences, and
    $$
    X_n=\sum_{j=1}^{k}Y_{k(n-1)+j}\qquad(n\ge 1).
    $$
    The Clergyman’s Conjecture asserts that the integer sequence
    $$
    \bigl(X_n-(k^2+1)n\bigr)_{n\ge 1}
    $$
    is $k$-automatic for every such $k$.

## Source or original work

    Wieb Bosma, René Bruin, Robbert Fokkink, Jonathan Grube, Anniek Reuijl, and Thian Tromp, Using Walnut to Solve Problems from the OEIS, Journal of Integer Sequences, volume 28 (2025), Article 25.3.8. Section Four, Conjecture Thirteen, printed page sixteen, immediately after Figure Seven.

## Definitions and assumptions

    The ranges of $X$ and $Y$ partition the positive integers. The block-sum recurrence with these increasing complementary sequences specifies the same pair as the greedy construction. The Lean target records this unique pair and uses auxiliary values $X_0=Y_0=0$. A sequence is $k$-automatic if a deterministic finite automaton with integer outputs reads the standard base-$k$ digits of each positive index $n$, most significant digit first, and returns its term.
