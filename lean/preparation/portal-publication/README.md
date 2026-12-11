# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Absolute incoherence under one-dimensional zero padding

## Original statement

    For every pair of integers $n,k$ with $1\le k\le n$ and $k\ne n-1$, and every complex $n\times n$ density matrix $\rho$, let $\widetilde{\rho}=\rho\oplus[0]$ be the density matrix obtained by appending one zero row and one zero column.
    
    Is $\rho$ absolutely $k$-incoherent if and only if $\widetilde{\rho}$ is absolutely $(k+1)$-incoherent?

## Source or original work

    Nathaniel Johnston, Shirin Moein, Rajesh Pereira, and Sarah Plosker posed this question in the fifth item of Section 5 on page 18 of arXiv:2205.05110v2. It asks whether Corollary 2 on page 17 extends to the other incoherence levels.

## Definitions and assumptions

    A density matrix is a Hermitian positive semidefinite matrix of trace one. In dimension $d$, a density matrix $A$ is $r$-incoherent if there is a finite family of vectors $v_1,\ldots,v_m\in\mathbb C^d$ for which
    $$
    A=\sum_{j=1}^m v_jv_j^*,\qquad
    \bigl|\{i:(v_j)_i\ne0\}\bigr|\le r\quad\text{for each }j.
    $$
    It is absolutely $r$-incoherent if $UAU^*$ is $r$-incoherent for every complex $d\times d$ unitary matrix $U$. Here $*$ denotes conjugate transpose.
    
    Corollary 2 proves the case $k=n-1$ for $n\ge2$. When $k=n$, both properties hold for every density matrix by spectral decomposition.
