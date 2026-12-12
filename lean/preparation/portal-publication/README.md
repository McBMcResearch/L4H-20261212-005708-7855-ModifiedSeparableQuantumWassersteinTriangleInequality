# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for the modified separable quantum Wasserstein distance

## Original statement

    For a fixed observable family $H$, write $C_H(A,B)$ for the minimum unmodified squared De Palma–Trevisan cost over separable couplings of the density matrices $A$ and $B$. For unit vectors $x,y$, the unmodified cost of their pure product is
    $$
    c_H(x,y)=\frac12\sum_{n=1}^N
    \left(x^*H_n^2x+y^*H_n^2y-2(x^*H_nx)(y^*H_ny)\right).
    $$
    In terms of the common-weight ensembles specified below,
    $$
    C_H(A,B)=\min_{(p_k,x_k,y_k)}\sum_{k=1}^K p_k c_H(x_k,y_k).
    $$
    Define the modified separable distance by
    $$
    D_H(A,B)=\sqrt{C_H(A,B)-\frac{C_H(A,A)+C_H(B,B)}{2}}.
    $$
    Each of the three costs under the square root is minimized over the couplings of its own pair of marginals. Does every choice of dimension, observable family and three states specified below satisfy the following triangle inequality?
    $$
    D_H(\rho,\tau)\le D_H(\rho,\omega)+D_H(\omega,\tau)
    $$

## Source or original work

    Géza Tóth and József Pitrik, Quantum Wasserstein distance and its relation to several types of fidelities, arXiv preprint, version six, 2026. Page eleven, section three, subsection C, opening of part three on the triangle inequality. Page nine, equation ninety, defines the modified quantity. Pages three and four give the separable optimization and its expansion over paired pure states.

## Definitions and assumptions

    Let $d\ge 1$ be any finite dimension and $H=(H_1,\ldots,H_N)$ any finite family of Hermitian matrices on $\mathbb C^d$. Let $\rho,\omega,\tau$ be arbitrary positive semidefinite matrices of trace one on this same space. Use the same family $H$ for every cost in the inequality.
    
    For each pair of marginals $A,B$, the minimum ranges over every finite ensemble length $K\ge 1$, real weights $p_k\ge 0$ with $\sum_{k=1}^K p_k=1$, and unit vectors $x_k,y_k\in\mathbb C^d$ satisfying
    $$
    \sum_{k=1}^K p_k x_kx_k^*=A,\qquad
    \sum_{k=1}^K p_k y_ky_k^*=B.
    $$
    Here $*$ denotes conjugate transpose.
