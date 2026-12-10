# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cao–Zhang–Shi–Zhao conjecture on MABK robustness positivity for block sizes one and two

## Original statement

    Set $\kappa=1-1/\sqrt{2}$ and $c=(1+\sqrt{2})/\sqrt{2}$. Let $n$ be an integer with $n\ge 6$. Let $T\subseteq\{1,\ldots,n\}$ have size $1$ or $2$, and let $J=\{1,\ldots,n\}\setminus T$. Each $v_i$ is real and satisfies $0\le v_i\le\kappa$. For each block $E$ equal to $T$ or $J$, define
    
    $$
    \begin{aligned}
    A_E&=\prod_{i\in E}(1-cv_i), & B_E&=\prod_{i\in E}(cv_i),\\
    X_E&=\prod_{i\in E}(1-v_i)^2, & Y_E&=\prod_{i\in E}v_i(2-v_i),\\
    U_E&=\prod_{i\in E}(1-cv_i)(1-v_i), &
    V_E&=\prod_{i\in E}(cv_i)\sqrt{2v_i-v_i^2}.
    \end{aligned}
    $$
    
    With this notation, the scalar expression $\lambda_{\vec a}$ in equation (S57) is
    
    $$
    \begin{aligned}
    \lambda_T(v) ={}& 1 + c^n\prod_{i=1}^n v_i(1-cv_i)\\
    &+\sqrt{2}\,(A_T B_J+B_T A_J)\\
    &-(\sqrt{2}+1)^2(X_T Y_J+Y_T X_J)\\
    &+(2+\sqrt{2})(U_T V_J+V_T U_J).
    \end{aligned}
    $$
    
    Prove that $\lambda_T(v)\ge 0$ for every such $n$ and $T$ and every $v\in[0,\kappa]^n$.

## Source or original work

    Shen Cao, Xingjian Zhang, Fei Shi, and Qi Zhao, Size-Independent Robustness in Multipartite Bell Self-Testing, arXiv:2608.30851v1 (2026). Supplemental Material, §C, “Efficient Verification of Optimal Lower Bound.” Equation (S57), p. 37. Case 3, pp. 38–39, with the conjecture in the paragraph immediately before Table II on p. 39.

## Definitions and assumptions

    Let $n$ be an integer with $n\ge 6$. Let $T\subseteq\{1,\ldots,n\}$ have size $1$ or $2$, and let $J=\{1,\ldots,n\}\setminus T$. Each $v_i$ is real and satisfies $0\le v_i\le\kappa$.
