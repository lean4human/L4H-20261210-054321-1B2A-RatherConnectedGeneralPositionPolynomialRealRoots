# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real-rootedness of general position polynomials of connected graphs (Rather, §8, item 1)

## Original statement

    Let $G$ be a nonempty finite connected simple undirected graph. Does its general position polynomial $\psi(G;x)$ have only real zeros if and only if $G$ is complete?

## Source or original work

    Bilal Ahmad Rather, Explicit Formulas and Unimodality Phenomena for General Position Polynomials, arXiv:2603.06930v3 (24 June 2026), DOI 10.48550/arXiv.2603.06930. §8, item 1, p. 29. The graph convention is in §1, pp. 1–2, and the polynomial is defined in §2, p. 4.

## Definitions and assumptions

    For vertices $u,v$ of $G$, let $d_G(u,v)$ be their shortest-path distance. A set $S\subseteq V(G)$ is in general position if it contains no pairwise distinct $u,v,w$ with $d_G(u,w)=d_G(u,v)+d_G(v,w)$.
    
    For each $k\ge 0$, let $\alpha_k(G)$ be the number of $k$-element general position sets, including the empty set when $k=0$. The general position polynomial is
    $$
    \psi(G;x)=\sum_{k=0}^{|V(G)|}\alpha_k(G)x^k.
    $$
    Having only real zeros means that every $z\in\mathbb C$ satisfying $\psi(G;z)=0$ has $\operatorname{Im}z=0$.
