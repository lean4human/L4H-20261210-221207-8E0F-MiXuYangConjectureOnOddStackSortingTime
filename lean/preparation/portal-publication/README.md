# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum sorting time for odd lengths in the Mi–Xu–Yang stack

## Original statement

    For every odd integer $n\ge 3$, determine whether the following equality holds for the single stack map $t$.
    
    $$\max_{\pi\in S_n}m_t(\pi)=2n-3.$$

## Source or original work

    Jared Mi, Jeffrey Xu, and Jason Yang. Partially Restricted Stacks as Functions. Enumerative Combinatorics and Applications 5(3), Article S2R22, 2025. DOI 10.54550/ECA2025V5S3R22. Page 4, odd-length branch of Conjecture 4.1.

## Definitions and assumptions

    Let $S_n$ be the set of permutations of $\{1,\ldots,n\}$ and write $\mathrm{id}_n=(1,2,\ldots,n)$. The map $t=s_{(\{12,21\},1)}$ processes its input from left to right, beginning with an empty stack and an empty output. Push the next input entry if the resulting stack, read from top to bottom, does not contain both an increasing pair (pattern $12$) and a decreasing pair (pattern $21$). The entries of a pair need not be adjacent. If the push is forbidden, pop the top entry to the end of the output and retry the same input entry. When the input is exhausted, pop the remaining entries to the output in stack order. The resulting permutation is $t(\pi)$. Define $m_t(\pi)=\min\{j\in\mathbb Z_{\ge 0}:t^j(\pi)=\mathrm{id}_n\}$, with $t^0$ the identity map. The authors prove that such an iterate exists for every permutation.
