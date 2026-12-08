# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fair EF1 necklace splitting with distinct valuations and the smaller cut bound (Alon–Grabarz–Grytczuk–Więcławska, Question 6.2)

## Original statement

    Let $t\ge 3$ and $k\ge 1$. An open necklace consists of a finite sequence of beads $x_1,\ldots,x_n$ in which exactly $k$ colours occur. The number of beads of each colour is divisible by $t$. Recipient $i$ assigns a nonnegative real value $v_i(x)$ to each bead $x$ and values a bundle $B$ by $v_i(B)=\sum_{x\in B}v_i(x)$. The recipients' valuation functions are pairwise distinct.
    
    Must there be an assignment of all beads to the $t$ recipients, giving bundles $B_1,\ldots,B_t$, such that for each colour, all bundles contain the same number of beads of that colour and the assignment uses at most $(t-1)(k+1)$ cuts? The cut count is the number of indices $1\le r<n$ for which $x_r$ and $x_{r+1}$ go to different recipients. The assignment must be envy-free up to one bead (EF1) for every recipient. For every ordered pair $i,j$, it must satisfy
    $$v_i(B_i)\ge v_i(B_j)-M_i(B_j),$$
    where $M_i(B)$ is the greatest value $v_i(x)$ of a bead $x\in B$, and $M_i(\varnothing)=0$.

## Source or original work

    Noga Alon, Zuzanna Grabarz, Jarosław Grytczuk, and Marta Więcławska, Fair splitting of necklaces with valued beads, arXiv:2612.09956v1, 6 December 2026. Section 6.3, Question 6.2 (p. 24), parenthetical cut bound, and Definition 1.1 (p. 2).

## Definitions and assumptions

    There are $t\ge 3$ recipients and $k\ge 1$ colours occurring on a finite, linearly ordered necklace. Every colour count is a multiple of $t$. Each recipient has a nonnegative additive real valuation, and the valuation functions are pairwise distinct.
