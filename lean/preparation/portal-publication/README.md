# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yurischev’s weak unimodality hypothesis for two-qubit X-state conditional entropy

## Original statement

    Let $p_1,\ldots,p_5$ be real parameters and $x\in[0,1]$. Set
    $$
    \begin{aligned}
    w&=\frac{|p_3+p_4|+|p_3-p_4|}{4},\\
    r_1(x)&=(p_1+p_5x)^2+4w^2(1-x^2),\\
    r_2(x)&=(p_1-p_5x)^2+4w^2(1-x^2),\\
    q_\pm(x)&=\frac{1\pm p_2x}{2},\\
    a_{1,\pm}(x)&=\frac{1+p_2x\pm\sqrt{r_1(x)}}{4},\\
    a_{2,\pm}(x)&=\frac{1-p_2x\pm\sqrt{r_2(x)}}{4}.
    \end{aligned}
    $$
    For $k=2,4$, let $h_k(t_1,\ldots,t_k)=-\sum_{i=1}^k t_i\log_2 t_i$ denote Shannon entropy in bits, with $0\log_2 0=0$. The conditional entropy in equation (A1) is
    $$
    f_1(x)=-h_2(q_+(x),q_-(x))+
    h_4(a_{1,+}(x),a_{1,-}(x),a_{2,+}(x),a_{2,-}(x)).
    $$
    For every admissible parameter tuple, does there exist $x_m\in[0,1]$ such that $f_1$ is nondecreasing on $[0,x_m]$ and nonincreasing on $[x_m,1]$, or nonincreasing on $[0,x_m]$ and nondecreasing on $[x_m,1]$?

## Source or original work

    M. A. Yurischev, Extremal properties of conditional entropy and quantum discord for XXZ, symmetric quantum states, arXiv:1702.03728v3 (14 April 2017). Quantum Information Processing 16, 249 (2017). DOI 10.1007/s11128-017-1701-0. The Introduction states the unimodality hypothesis on PDF p. 3. The Appendix defines weak unimodality on p. 20, gives equation (A1) on p. 21, and states the unnumbered Conjecture in terms of interior local extrema on p. 22.

## Definitions and assumptions

    A parameter tuple is admissible if $q_+(x),q_-(x),a_{1,+}(x),a_{1,-}(x),a_{2,+}(x),a_{2,-}(x)\ge 0$ for every $x\in[0,1]$. The arguments of each entropy sum to one by their formulas. The measurement coordinate is $x=\cos\theta$ for $\theta\in[0,\pi/2]$.
