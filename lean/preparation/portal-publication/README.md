# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A400644 conjecture on the consecutive-ratio limit of a rounded three-term norm recurrence

## Original statement

    Let $(a_n)_{n\ge 1}$ be the sequence of nonnegative integers specified below. Show that $a_n>0$ for $n\ge 3$ and that
    
    $$\lim_{n\to\infty}\frac{a_{n+1}}{a_n}=\rho,$$
    
    where $\rho$ is the largest positive real root of $x^6-x^4-x^2-1=0$. Equivalently, $\rho$ is the positive square root of the tribonacci constant, the largest positive root of $t^3-t^2-t-1=0$.

## Source or original work

    Bence Bernáth, The On-Line Encyclopedia of Integer Sequences, A400644 (2026), revision 28. The conjecture appears in the second paragraph of COMMENTS. The recurrence is in the entry title, the starting index in OFFSET, and the initial values in MATHEMATICA and PROG.

## Definitions and assumptions

    The positive-index sequence has $a_1=a_2=0$ and $a_3=1$. For every integer $n\ge 3$, it satisfies
    
    $$a_{n+1}=\operatorname{round}\!\left(\sqrt{a_n^2+a_{n-1}^2+a_{n-2}^2}\right).$$
    
    Here $\operatorname{round}$ means rounding to the nearest integer. These data specify the sequence uniquely on the positive indices.
