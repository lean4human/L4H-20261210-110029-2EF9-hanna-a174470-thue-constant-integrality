# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s integrality conjecture for the Thue constant generating series (OEIS A174470)

## Original statement

    Prove or disprove that the ordinary generating series
    $$
    F(x)=\exp\!\left(\sum_{n\ge1}\frac{b(n)(3x)^n}{n}\right)
    $$
    has integer coefficients. More precisely, the specified series exists in $\mathbb Q[[x]]$, and for every series $F$ given by this formula and every natural-number degree $N$, there is an integer $z$ with $[x^N]F(x)=z$.

## Source or original work

    Paul D. Hanna, OEIS A174470, revision 2. The entry name gives the generating function, and the sole COMMENTS line states the conjecture. OFFSET starts the sequence at zero. The AUTHOR field dates the entry to March 28, 2010.

## Definitions and assumptions

    Let $b(n)=\mathrm{A014578}(n)$ be the digits of the binary expansion of the Thue constant, also called Roth’s constant. In the OEIS indexing, $b(0)=0$. For $n\ge1$, $b(n)=1$ if the $3$-adic valuation $v_3(n)$ is even and $b(n)=0$ if it is odd. The sum in the exponent has zero coefficient in degree zero, so the exponential is taken in the ring $\mathbb Q[[x]]$ of rational formal power series.
