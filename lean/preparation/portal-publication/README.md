# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s square-residue conjecture for OEIS A380680

## Original statement

    Let $a(n)$ be the coefficient of $x^n$ in the generating series of OEIS A380680. The terms at $k$ and $-k$ agree and the term at $k=0$ is $1$, giving the two forms in the entry.
    
    $$
    \begin{aligned}
    A(x)=\sum_{n\ge 0}a(n)x^n
    &=\sum_{k\in\mathbb Z}x^{k^2}\frac{(2-x^k)^k}{(1-2x^k)^k}\\
    &=1+2\sum_{k\ge 1}x^{k^2}\frac{(2-x^k)^k}{(1-2x^k)^k}.
    \end{aligned}
    $$
    
    Does Hanna’s conjecture hold for every positive integer $n$?
    
    $$
    a(n)\equiv 2\pmod 4 \quad\Longleftrightarrow\quad n\text{ is a square},
    \qquad
    n\text{ is not a square}\quad\Longrightarrow\quad 4\mid a(n).
    $$

## Source or original work

    Paul D. Hanna, OEIS A380680, The On-Line Encyclopedia of Integer Sequences, entry dated 6 February 2025. COMMENTS, second comment, and FORMULA (1)–(2).

## Definitions and assumptions

    The series is expanded formally at $x=0$ using the folded expression. For $k\ge 1$ the denominator has constant coefficient $1$, and the factor $x^{k^2}$ makes each degree depend on finitely many summands. The congruences are over the integers. The Lean target asks for an integer whose rational cast equals the coefficient and requires both congruence clauses for that integer.
