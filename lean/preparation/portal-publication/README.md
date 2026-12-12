# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Camassa–Holm solutions from regular and singular Benenti levels

## Original statement

    Which Camassa–Holm solutions are obtained from the regular and singular levels of the rational Benenti system in each eigenvalue region? Let $D$ be any nonempty connected open domain in the $(t,x)$ plane, let $(q,u)$ be smooth real fields on $D$, and fix a region, a level $(E,J)$ and a choice of regular or singular. The source construction uses the commuting Hamiltonian flows of $h$ in space and $-f$ in time. If $(w,z)$ are the position coordinates of their joint solution on the chosen level and in the chosen region, the reconstructed fields on $D$ are
    $$
    q(t,x)=w(t,x-at/2)-a/2,\qquad u(t,x)=-k/z(t,x-at/2)^2.
    $$
    
    Prove the following necessary and sufficient test for the pair to be reconstructed with the specified region, level and regularity. The fields satisfy $u<0$ and
    $$
    u_t=2u q_x+q u_x,\qquad u=q_{xx}+2q.
    $$
    For one constant sign $\varepsilon\in\{-1,1\}$, set $W=q+a/2$ and $Z=\varepsilon\sqrt{-k/u}$. At every point of $D$ the state
    $$
    s=(W,Z,Z_x-Wq_x,q_x)
    $$
    lies in the specified region, satisfies $h(s)=E$ and $f(s)=J$, and obeys
    $$
    q_t+(a/2)q_x=Z_x,\qquad
    Z_{xx}=\tfrac12 q_x^2+Wq_{xx}-(-3W^2+2Z+2aW-b).
    $$
    In the real-eigenvalue region the singular label holds exactly when $P_{E,J}(\lambda)=E\lambda^2-J\lambda-c(\lambda)$ has a real repeated root. In the nonreal-eigenvalue region it holds exactly when $P_{E,J}$ has a nonreal repeated root. The regular label requires the absence of a repeated root of the corresponding type.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv preprint, first version, 2026. Section Four, subsection Three, Problem Nineteen, page Thirty-Three.

## Definitions and assumptions

    Let $c$ be a real monic quintic with five distinct real roots and $k=c(0)>0$. Write $a=[\lambda^4]c$ and $b=[\lambda^3]c$. Use the rational Benenti system with $m(\lambda)=\lambda$ and canonical coordinates $(w,z,p_1,p_2)$ on the domain $z\ne 0$. Set
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad
    c(M)M^{-1}=g_1 M+g_2 I,\qquad h=h_0+g_1,\qquad f=f_0-g_2,
    $$
    where
    $$
    h_0=p_1p_2+\tfrac12 wp_2^2,\qquad
    f_0=\tfrac12\bigl(-p_1^2-2wp_1p_2+(z-w^2)p_2^2\bigr).
    $$
    The real-eigenvalue region is $w^2-4z\ge 0$ and the nonreal-eigenvalue region is $w^2-4z<0$. A joint level in a given region is singular if it contains a point in that region where $d(h,f)$ has rank less than two, and is regular otherwise.
