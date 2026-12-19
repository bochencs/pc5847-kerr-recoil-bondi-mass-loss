# Bondi energy on the initial rest-frame cuts of a settling Kerr exterior

## Statement and conventions

Take the data, solution and parameters of P. Hintz, *Nonlinear stability of subextremal Kerr black holes*, [arXiv:2606.28253v2](https://arxiv.org/pdf/2606.28253v2), Theorem 13.1. We allow every fixed initial spin $|a_0|<m_0$. The smallness threshold may depend on this background. The vacuum data have initial ADM four-momentum $(m_0,0)$ and the partial expansions and smallness of (13.1a)–(13.1b) there. In the asymptotic spatial chart the allowed corrections to Kerr have finitely many terms to the prescribed orders, with powers $r^{-z}$ times polynomials in $\log r$, $\operatorname{Re}z>1+\epsilon_0$ for the metric and one additional inverse power for the second fundamental form. The respective weighted remainders have orders $3+\epsilon_0$ and $4+\epsilon_0$ in the smooth b-Sobolev scale of that theorem.

Put $G=\phi_S^*g$. We prove that, in the round frame of the cuts $u=t_*$ on future null infinity, the Bondi energy satisfies
$$
 M_B(G;-∞)=m_0,\qquad M_B(G;+∞)=m\cosh\chi,\qquad
 M_B'(G;u)=-\frac1{32\pi}\int_{S^2}|N|_q^2\,d\omega,
 \qquad N=\left.r\partial_{t_*}\pi_0(\phi_S^*h)\right|_{\mathscr I^+}.
$$
Here $q$ is the unit round metric, $d\omega$ its area measure, $\pi_0$ the trace-free projection in the rescaled angular coframe, and $\chi=\tfrac12\max_{S^2}|S|$. The endpoint notation denotes limits. “Mass” in this formula means the time component of the Bondi four-momentum in the specified frame.

We use the geometric definition by Hawking masses on outgoing null hypersurfaces approaching the cuts, with generators labeled by their limiting angles and with luminosity radius. This is the construction described in P. Hintz and A. Vasy, *Stability of Minkowski space and polyhomogeneity of the metric*, [arXiv:1711.00195](https://arxiv.org/pdf/1711.00195v2), §§1.3 and 8, in particular (8.55) and Lemma 8.16. We construct these surfaces below. No mass-loss or endpoint theorem for another class of data is needed.

The stability theorem is the input stipulated in the question. We first detail the precise estimates used from it. All subsequent arguments concern a neighborhood of infinity. The key auxiliary quantity is a **linear** surface integral of the actual metric perturbation in a flat background. Its evolution on a cylinder is controlled by a quadratic expression. The Hawking mass differs from its null limit by an explicit shear term.

## 1. Three consequences of the stability theorem

Use signature $(-,+,+,+)$ and the Cartesian coordinates of Hintz (3.4), so that $r=|x|$, $n=x/r$, $t=u+r$. This $t$ is the time of the radial compactification. Write $\eta=-dt^2+dx^2$, $p=G-\eta$. Unprimed coordinates refer to $G$, primed coordinates to $g$. Write $\Lambda$ for the proper orthochronous Lorentz transformation obtained from (3.39) by replacing the cutoff product by one. Since $S$ is a degree-one spherical harmonic, (3.38)–(3.39) give $(\Lambda\partial_t)^{0'}=\cosh\chi$.

We use the small boost regime of Theorem 13.1, in which the reference metric cutoff estimates of Lemma 3.19 apply to the inverse boost. Choose a fixed sufficiently small $0<c<1$ with $(1+c)\tanh\chi<1$, possible even for any fixed finite rapidity. For large $r$ in $|u|\le cr$, $\phi_S$ agrees with $\Lambda$. Indeed the boosted flow segments from the null directions stay on the null directions, where the exterior cutoff is one and the interior cutoff is zero. The same holds on a sufficiently small neighborhood by the cutoff plateaux in Definition 3.17 and compactness of the sphere and flow interval. More explicitly these segments stay at large radius with $t/r$ close to one, well to the future of the initial slice. For the latter assertion, the initial time of Lemma 3.7 equals $t$ plus a constant at large radius. Throughout this region $r'\asymp r$ and $u'/u=(t+r)/(t'+r')$ with smooth continuation through $u=0$, by Lorentz invariance. On decreasing $c$ we thus have by Hintz (13.3)
$$
 G=g_{b_0}+\Lambda^* h .
$$
The Kerr metric with parameters $(M,a)$ in its own chart satisfies
$$
 g_{M,a}=\eta+\frac{2M}{r}\,du^2+O(r^{-2})
 \tag{1}
$$
in Cartesian components, with each derivative of the stationary error gaining one inverse power of $r$ (Hintz (3.19), (3.21) and Proposition 3.10).

More generally, the stability input on the image of the initial future domain is
$$
 \operatorname{Ric}(g)=0,\qquad
 g=(1-\chi_K)(\phi_S)_*g_{b_0}+\chi_K g_b+h
$$
with $b_0=(m_0,a_0)$, $b=(m,a)$ and $h$ as in (13.2) of Hintz. The cutoff $\chi_K$ is one deep in the late timelike cone and zero near the outgoing null directions. Its subscript labels the Kerr face. We will use $K$ separately as a positive real cone parameter.

We use the following estimates, expressing tensor components in fixed smooth local angular frames when appropriate.

* **Cylinder.** With $s=(1+u^2)^{1/2}$,
$$
 |\partial^j p|\le C_j r^{-1}s^{-j},\qquad |u|\le cr,\quad j=0,1,2,
 \tag{2}
$$
where $\partial$ is Cartesian. At $u=-cr$, $G-g_{b_0}=O(r^{-1-\delta})$ with first derivatives $O(r^{-2-\delta})$, for some $\delta>0$.
* **Fixed cuts.** Locally uniformly in $u$, for some $0<\delta<1$,
$$
 p=r^{-1}H(u,n)+O(r^{-1-\delta}),\qquad
 H_{\mu\nu}k^\nu=0,\quad \eta^{\mu\nu}H_{\mu\nu}=0,\qquad k=du=(1,-n).
 \tag{3}
$$
Indices on $k$ and $H$ are raised with $\eta$. The error has the same bound after arbitrary products of $\partial_u$, $r\partial_r$ at fixed $u$, and angular derivatives. Let $C$ denote the restriction of $H$ to the unit tangent two-plane perpendicular to $n$ in the spatial slice, identified with $T_nS^2$. Then $C$ is trace-free and $N=\dot C$, where a dot denotes $\partial_u$. Furthermore $|C|\le C_0$, $|\dot C|\le C_1/s$ globally.
* **Timelike region in the primed chart.** Set $p'=g-\eta$. On compact ranges $0<d\le u'/r'\le D<∞$,
$$
 |\partial'^j p'|\le C_{d,D}(1+\log r')\,(r')^{-1-j},\qquad j=0,1,2.
 \tag{4}
$$
For all sufficiently large $K$ on $u'=Kr'$,
$$
 |\partial'(g-g_b)|\le C (r')^{-2} K^{-2-\epsilon_K},
 \tag{5}
$$
where $\epsilon_K>0$ denotes the fixed exponent of the Kerr face in Theorem 13.1, independent of the variable $K$.

We give the details connecting these estimates to the stability input. All orders below are for components in a bounded Cartesian frame or the equivalent coframe $du',dr',r'\,dy'$ on local angular charts. In (13.2), (5.5)–(5.8), (11.8) the least real part of an exponent at the null face is one. At that order only the trace-free angular and $11$ terms occur, without logarithms. The $11$ covector factor is $(du')^2$ by (3.29). All other orders are separated from one by a positive gap. To use two orders simultaneously, apply the recursive expansion of Hintz, Definition 2.8, at one face and then at the intersecting face to each coefficient and to the weighted remainder. This gives the product of the two leading weights whenever the leading terms have no logarithms. The infinite regularity weighted remainders have the indicated pointwise bounds with all derivatives tangent to the faces. Indeed in negative logarithms of the defining functions the weighted Sobolev estimates after division by the weights become ordinary Sobolev estimates on translated unit boxes, and the uniform bounds follow by Sobolev embedding. Powers of logarithms at strictly higher orders are absorbed by decreasing the gap. At the past corner the two weights can be taken as $\rho_I=(2-u')/r'$, $\rho_0=1/(2-u')$, with orders one and at least $1+\delta$ respectively. At the future corner they are $\rho_I=(2+u')/r'$, $\rho_+=1/(2+u')$, both with order one. The possible logarithm at order one in $\rho_+$ is supported on $\operatorname{supp}d\chi_K$ by Theorem 13.1 and is absent near this corner. In particular, $r'h$ is bounded with all products of $s'\partial_{u'}$, $r'\partial_{r'}|_{u'}$ and angular derivatives across both corners, where $s'=(1+(u')^2)^{1/2}$. These vector fields have bounded smooth coefficients in the logarithmic derivative frames there by (3.4c)–(3.4e). This proves (2) by the chain rule and the exact boost, including the intermediate regime $|u|\to∞$, $|u|/r\to0$. At $u=-cr$ use the spacelike order $>1$ in (13.2) away from the null face.

For (3), at fixed $u$, $r'/r$ and $n'$ have smooth limits with $O(r^{-1})$ errors, as does $u'$ since $u'=u(t+r)/(t'+r')$. The leading $11$ and angular terms in the primed chart annihilate $(1,n'_{\rm lim})$ and have zero Minkowski trace. The vector $\Lambda(1,n)$ is proportional to $(1,n'_{\rm lim})$, so these conditions persist under pullback. Equation (1) has the same properties and contributes nothing to $C$. Thus $C=\lim r\pi_0(\phi_S^*h)$ and the stated bounds follow from (2).

For (4) use (3.4f) and (13.2) with its one allowed leading logarithm. The reference contribution
$(1-\chi_K)((\phi_S)_*g_{b_0}-\eta)$ is $O(1/r')$ with all logarithmic and angular derivatives by (3.44) applied to the inverse boost, since the initial-time cutoff there equals one in this region at large radius. This estimate keeps the full factor $1-\chi_K$. The other reference contribution $\chi_K(g_b-\eta)$ has the same bound by (1). In the narrow cone (3.4g) the weights are $1/r'$ and $r'/u'$, of orders one and $2+\epsilon_K$. Here again the leading logarithm is absent, and the reference metric is $g_b$. Cartesian differentiation costs at most $1/r'$ times a bounded combination of logarithmic and angular derivatives, yielding (5).

## 2. Translation integrals

Write $E$ for the Einstein tensor, $E_1$ for its linearization at $\eta$, using $\operatorname{Ric}_{\mu\nu}=\partial_\lambda\Gamma^\lambda_{\mu\nu}-\partial_\nu\Gamma^\lambda_{\mu\lambda}+\cdots$. Define
$$
 V_\mu=\partial^\alpha p_{\alpha\mu}-\partial_\mu\operatorname{tr}_\eta p,
 \qquad
 U_{\mu\rho\nu}=\partial_\mu p_{\rho\nu}-\partial_\rho p_{\mu\nu}
       +\eta_{\rho\nu}V_\mu-\eta_{\mu\nu}V_\rho .
$$
This tensor is skew in its first two indices. Differentiating gives
$$
 \partial^\rho U_{\mu\rho\nu}
 =\partial_\mu\partial^\rho p_{\rho\nu}-\Box p_{\mu\nu}
 +\partial_\nu V_\mu-\eta_{\mu\nu}\partial^\rho V_\rho=2E_1(p)_{\mu\nu},
 \tag{6}
$$
by the linear Christoffel formula, with $\Box=\partial^\alpha\partial_\alpha$. For constant $X$ and an oriented two-surface $\Sigma$ use
$$
 Q_X[p;\Sigma]=-\frac1{16\pi}\int_\Sigma *_\eta
 \left(\tfrac12 U_{\mu\rho\nu} X^\nu\,dx^\mu\wedge dx^\rho\right)
$$
with spacetime orientation $dt\wedge dx^1\wedge dx^2\wedge dx^3$. On the outward sphere $r=R$, $t=R+u$, take $X=\partial_t$ and denote this quantity by $Q_R(u)$. Its expression and derivative are
$$
 Q_R(u)=\frac{R^2}{16\pi}\int n_i(\partial_jp_{ij}-\partial_i p_{jj})\,d\omega,
 \qquad
 Q'_R(u)=\frac{R^2}{8\pi}\int n_i E_1(p)_{i0}\,d\omega .
 \tag{7}
$$
Indeed $U_{0i0}=\partial_jp_{ji}-\partial_i p_{jj}$ and $\partial_tU_{0i0}=2E_1(p)_{i0}-\partial_jU_{ij0}$. The integral of $n_i\partial_jU_{ij0}$ vanishes since $\partial_j n_i$ is symmetric and $n_iU_{ij0}$ is tangential in $j$, giving a sphere divergence. More generally, by (6) the exterior derivative of the integrand of $Q_X$ is a constant linear combination of $E_1(p)_{\mu\nu}X^\nu$ times coordinate three-forms. This follows by antisymmetrizing the derivative of the Hodge dual, or by evaluating (6) in each of the four coordinate three-planes. Thus a deformation with Euclidean three-volume counted with multiplicity $A_3$ changes the integral by at most $C |X| A_3\sup |E_1(p)|$.

Vacuum gives the elementary estimate wherever $p$ is small,
$$
 |E_1(p)|\le C\bigl(|p|\,|\partial^2 p|+|\partial p|^2\bigr).
 \tag{8}
$$
Indeed the coefficient of the second derivatives in $E$ is smooth in the metric and the remaining terms are quadratic in first derivatives with smooth coefficients. Hence $|Q'_R(u)|\le C s^{-2}$ on $|u|\le cR$. This uniform integrable bound will also control both ends of the cylinder.

## 3. End spheres

At $u=-cR$ the error relative to (1) contributes $o(1)$ to $Q_R$ by (2). For $p_{ij}=(2M/r)n_i n_j$ the spatial integrand in (7) is $4M/r^2$, so
$$
 \lim_{R\to∞}Q_R(-cR)=m_0 .
 \tag{9}
$$

At $u=cR$ the integral equals $Q_{\Lambda\partial_t}[p';\Lambda\Sigma]$ by Lorentz covariance of (6) and the Hodge star, since the boost is exact on a neighborhood of the sphere (take $c$ slightly smaller if necessary). In the primed chart deform $\Lambda\Sigma$ to the round sphere at $t'=(1+c)R$, $r'=R$ by running the constant Lorentz boosts from full rapidity to zero on the original sphere. Then deform at $r'=R$ to $t'=(1+K)R$, with $K$ fixed and large. On the first deformation the squared proper time from the origin is $((1+c)^2-1)R^2$. The component parallel to the boost is transformed by $x_\parallel\mapsto\cosh\lambda (x_\parallel+(1+c)R\tanh\lambda)$ and the transverse components are unchanged for $0\le\lambda\le\chi$. Hence $r'\ge R(1-(1+c)\tanh\chi)>0$ and $r'\asymp R$ uniformly. Both deformations thus have $r'\asymp R$ and $u'/r'$ in a compact subinterval of $(0,∞)$ depending on $K$.

To check the domain, the original region $\Omega=\{t_{\rm IVP}\ge0,\ r\ge m_0\}$ contains a neighborhood of each compact subset of the interior of punctured timelike infinity by (3.4f) and Lemma 3.7. The lifted cutoff flow (3.41) preserves this face and its interior in both directions. Therefore $\phi_S(\Omega)$ also contains a neighborhood of every such compact subset. This covers both deformations for large $R$ at each fixed $K$. The two deformations are dilations by $R$ of fixed smooth parametrizations. Equations (4), (8) give a total charge error bounded by
$$
 C_K R^3(1+\log R)^2 R^{-4}=o_K(1)
$$
where the limit is in $R$ for each fixed $K$. At the resulting sphere (5) bounds the contribution from $g-g_b$ by $C K^{-2-\epsilon_K}$. For the leading term of (1), $p'_{0j}=-2m n'_j/r'$ is odd and stationary. Thus $U_{0ij}=-\partial'_i p'_{0j}+\delta_{ij}\partial'_k p'_{k0}$ is even, and contraction with $n'_i$ integrates to zero. This gives zero for each spatial translation. Its time charge is $m$. The stationary $O(R^{-2})$ error in (1) costs $O(R^{-1})$. Consequently
$$
 \limsup_{R\to∞}|Q_R(cR)-m\cosh\chi|\le C K^{-2-\epsilon_K}
$$
for every sufficiently large $K$, giving
$$
 \lim_{R\to∞}Q_R(cR)=m\cosh\chi .
 \tag{10}
$$
In particular the argument requires no identification of the angular mass aspect at the future corner with a boosted Kerr profile.

## 4. The limiting derivative

At fixed $u$ the only contributions to $r^2(E-E_1)$ surviving at infinity are quadratic ones. In them one may substitute
$$
 rp\to H,\qquad r\partial_\mu p\to k_\mu\dot H,\qquad
 r\partial_\mu\partial_\nu p\to k_\mu k_\nu\ddot H,
$$
by (3). Indeed a Cartesian derivative decomposes into $k_\mu\partial_u$ plus a bounded combination of $\partial_r|_u$ and $r^{-1}$ times angular derivatives. When differentiating twice, derivatives hitting $k$ cost $O(r^{-1})$. Taylor terms beyond quadratic are $O(r^{-3})$ on compact cut intervals because the inverse metric is smooth near $\eta$. Thus the coefficient is the second-order coefficient of the Einstein tensor of $\eta+zH(v)$ at a point, freezing the angular direction and taking $v$ affine with differential $k$. This replacement concerns only the nonlinear terms.

For clarity the first two connection coefficients in powers of $z$ are
$$
 A^\lambda_{\mu\nu}=\tfrac12(k_\mu\dot H^\lambda{}_\nu+k_\nu\dot H^\lambda{}_\mu-k^\lambda\dot H_{\mu\nu}),
 \qquad B^\lambda_{\mu\nu}=-H^\lambda{}_\sigma A^\sigma_{\mu\nu}.
$$
Transversality, zero trace and $k^2=0$ imply $A^\lambda_{\mu\lambda}=0$ and $k_\lambda A^\lambda_{\mu\nu}=k_\lambda B^\lambda_{\mu\nu}=0$. Thus the first Ricci coefficient vanishes in this affine model. Also
$$
 B^\lambda_{\mu\lambda}=-\tfrac12 k_\mu H:\dot H,\qquad
 A^\lambda_{\nu\sigma}A^\sigma_{\mu\lambda}=\tfrac14 k_\mu k_\nu\dot H:\dot H.
$$
In the last product the only surviving pairing takes $k_\nu$ and $k_\mu$ from the respective factors. The second Ricci coefficient is therefore
$$
 k_\mu k_\nu\left(\tfrac12\partial_u(H:\dot H)-\tfrac14\dot H:\dot H\right).
$$
It has zero trace, hence equals the second Einstein coefficient. Each contraction here reduces to the angular one since $H$ has only $du^2$, mixed $du$–angular and angular terms in the null coframe. Using vacuum and $k_0 n_i k_i=-1$ in (7), we get, locally uniformly,
$$
 \lim_{R\to∞} Q_R'(u)=f(u):=
 \frac1{16\pi}\partial_u\int C:N\,d\omega-
 \frac1{32\pi}\int |N|_q^2\,d\omega .
 \tag{11}
$$
Extend $Q'_R$ by zero outside the cylinder interval, calling the result $F_R$. For fixed $u$ and all sufficiently large $R$ the fundamental theorem of calculus gives
$$
 Q_R(u)=Q_R(-cR)+\int_{-∞}^u F_R(v)\,dv,
 \qquad Q_R(cR)=Q_R(-cR)+\int_{\mathbb R} F_R(v)\,dv.
$$
By (8), $|F_R(v)|\le C/(1+v^2)$ on the whole line. Dominated convergence in both identities with (9) and (10) now yields
$$
 Q(u):=\lim_{R\to∞} Q_R(u)=m_0+\int_{-∞}^u f(v)\,dv,
 \qquad Q(+∞)=m\cosh\chi .
 \tag{12}
$$

## 5. Physical null hypersurfaces ending on the designated cuts

We give the construction locally on any compact interval of cuts, allowing the lower radius of the chart to depend on the interval. All estimates in this and the next section are uniform there. Conormal errors here preserve their bounds under any finite number of angular, retarded-time and logarithmic radial derivatives. In retarded coordinates $(u,r,y)$, where $y$ denotes angles, (3) gives
$$
\begin{aligned}
 G_{uu}&=-1+A/r+O(r^{-1-\delta}),&
 G_{ur}&=-1+O(r^{-1-\delta}),& G_{rr}&=O(r^{-1-\delta}),\\
 G_{uA}&=B_A+O(r^{-\delta}),& G_{rA}&=O(r^{-\delta}),&
 G_{AB}&=r^2(q_{AB}+a_{AB}),\quad a=C/r+O(r^{-1-\delta}).
\end{aligned}
\tag{13}
$$
Here $A=H_{00}$ and $B$ is the mixed angular coefficient. In particular $\tau=\operatorname{tr}_q a=O(r^{-1-\delta})$. The inverse metric has $G^{uu}=O(r^{-1-\delta})$, $G^{ur}=-1+O(r^{-1-\delta})$, $G^{rr}=1-A/r+O(r^{-1-\delta})$, $G^{uA}=O(r^{-2-\delta})$, $G^{rA}=O(r^{-2})$, $G^{AB}=r^{-2}(q^{AB}+O(r^{-1}))$, by inversion in the coframe $(du,dr,r\,dy)$.

Seek null graphs $u=F(w,r,y)$ with $F\to w$ at infinity. With $P=\partial_y F$, let $J(r,y,F,P)$ be the small root $z$ of
$$
 0= G^{uu}-2G^{ur}z-2G^{uA}P_A+G^{rr}z^2
       +2G^{rA}zP_A+G^{AB}P_AP_B ,
$$
evaluating the metric at $u=F$. The derivative with respect to $z$ is near two. On bounded $P$, $J$ and all derivatives in $y,F,P,r\partial_r$ are $O(r^{-1-\delta})$ by implicit differentiation. In particular
$$
 J_P=O(r^{-2-\delta})+O(r^{-2}|P|).
$$
Solve the characteristic system, using a prime for differentiation in $r$ here,
$$
 y'=-J_P,\qquad Z'=J-P\cdot J_P,\qquad P'=J_y+P J_F,
 \qquad (y,Z,P)(∞)=(\theta,w,0),
 \tag{14}
$$
with $F$ in the right side replaced by $Z$. In a coordinate patch compactly inside a larger patch, the terminal integral equation (subtract the integral from $r$ to infinity of the right side from the limiting values) is a contraction on a small closed sup-norm ball of continuous paths for large lower radius. Indeed the bound and Lipschitz constant of the right side are both at most $C r^{-1-\delta}$. The fixed point has all parameter derivatives by differentiating that equation, since its linearized integral operator has norm less than one and every parameter derivative of the integrand is integrably bounded. Equivalently, the first derivative solves a linear integral equation by the same contraction, and each higher derivative has the same linear part with integrable source from lower derivatives. This gives $Z-w,P=O(r^{-\delta})$ with these derivatives. Substitution into $J_P$ improves the angular bound to $y-\theta=O(r^{-1-\delta})$ with derivatives, since the term linear in $P$ retains this gain upon parameter differentiation. Equation (14) gives the corresponding conormal estimates by repeated differentiation.

For variations in $\theta$ at fixed $w$ one has $(dZ-P\cdot dy)'=J_F(dZ-P\cdot dy)$ and the limiting value is zero. Hence $dZ=P\cdot dy$. The angular map is a diffeomorphism for large $r$ by its closeness to the identity in value and first derivatives (a local diffeomorphism of the compact sphere of degree one). The local constructions agree under coordinate changes by covariance of the characteristic system on covectors and uniqueness. Thus $Z=F(w,r,y)$ satisfies $F_r=J$, $F_y=P$, and $F_w=1+O(r^{-\delta})$. The curves at fixed $w,\theta$ are the null generators. In fact the ratio of angular to radial components of the metric dual of $du-Jdr-P\cdot dy$ is $-J_P$ by differentiation of the root equation. These constructions agree on common tails of overlapping cut intervals by uniqueness.

In $(w,r,\theta)$ the angular metric on $w,r$ constant is
$$
 \gamma_{AB}=r^2(q_{AB}+C_{AB}(w,\theta)/r+O(r^{-1-\delta})).
$$
Indeed the angular Jacobian differs from the identity by $O(r^{-1-\delta})$, the retarded-time shift changes $C$ by $O(r^{-\delta})$, and terms involving angular derivatives of $Z$ are $O(r^{-\delta})$ in the unscaled metric. Define the luminosity radius by $\rho=(\det\gamma/\det q)^{1/4}$. Trace-freeness gives $\rho=r+O(r^{-\delta})$, $\partial_r\rho=1+O(r^{-1-\delta})$. The angular metric is unchanged at corresponding points when switching to $\rho$ as radial coordinate, since the generator is orthogonal to the null hypersurface. Thus $w,\rho$ spheres have area $4\pi\rho^2$ and the same leading shear $C$. Also $G_{w\rho}=-1+o(1)$ directly by (13)–(14). Hence $w$ is normalized in the round asymptotic frame and agrees with $u$ on the boundary.

For any spacelike sphere $\Sigma$ with area radius $R_a$ and mean curvature vector $\mathcal H$ (trace of the vector-valued second fundamental form), put
$$
 m_H(\Sigma)=\frac{R_a}{2}\left(1-\frac1{16\pi}\int_\Sigma G(\mathcal H,\mathcal H)\,dS\right).
 \tag{15}
$$
We define $M_B(G;w)$ as the limit of (15) on $w$ constant, $\rho=R$ as $R\to∞$. The limit is established next. These spheres expressed as graphs over the original angles satisfy
$$
 u=w+f_R(y),\qquad r=R+g_R(y),\qquad
 \|f_R\|_{C^2}+\|g_R\|_{C^2}=O(R^{-\delta}),
 \tag{16}
$$
by the preceding estimates and implicit differentiation of the radius and angle changes.

## 6. Comparison with the linear charge

We will use a gain for the angular trace, needed because $r^2\partial_u\tau$ need not be a priori bounded by (13). For a Cartesian spatial perturbation on a constant $t$ slice, set $p_{nn}=p_{ij}n_i n_j$ and $b$ equal to the tangential projection of the spatial covector $n_i p_{ij}$ into the unit two-plane. In particular $p_{nn}=A/r+O(r^{-1-\delta})$. The identity
$$
 n_i U_{0i0}=\frac{2p_{nn}-\tau+\operatorname{div}_q b}{r}
       -\partial_r|_u\tau+\partial_u\tau
 \tag{17}
$$
follows by writing $n_i\partial_jp_{ij}=\partial_j(n_i p_{ij})-\tau/r$, using the polar-coordinate divergence of $p_{nn}n+b$ and $\partial_r|_t=\partial_r|_u-\partial_u$. By (6)–(8), $\partial_u(n_i U_{0i0})=O(r^{-2})$ at fixed cuts. Indeed $n_i\partial_j U_{ij0}$ is $r^{-1}$ times the angular divergence of the tangential vector $n_iU_{ij0}=O(r^{-1})$ with its angular derivatives. Differentiating (17) therefore yields the pointwise estimate
$$
 \partial_u^2\tau=O(r^{-2}).
 \tag{18}
$$
Integrating (17) at $u=w$, $r=R$ gives
$$
 Q_R(w)=\frac1{8\pi}\int\left(A+\tfrac12 R^2\partial_u\tau\right)\,d\omega+o(1).
 \tag{19}
$$

We compute (15) first on $u=w,r=R$. For coordinates $(z^a,y^A)$ with spheres given by constant $z^a$, define $\gamma_{AB}=G_{AB}$ and
$$
 T_a=\partial_a\log\sqrt{\det\gamma}
       -\operatorname{div}_\gamma(\gamma^{AB}G_{aB}\partial_A).
$$
Then $G(\mathcal H,\mathcal H)=G^{ab}T_aT_b$, where $G^{ab}$ is the block of the **full inverse**. Indeed the normal frame $\partial_a-\gamma^{AB}G_{aB}\partial_A$ has inverse Gram matrix $G^{ab}$, and the first area variation in this frame gives $T_a$ by taking half the angular trace of the Lie derivative. This equals minus the inner product with $\mathcal H$ up to choice of sign for the latter.

Use $z=(u,r)$. In (13) the angular log area density relative to $r^2 d\omega$ is $\tau/2-|C|_q^2/(4r^2)+O(r^{-2-\delta})$ by the log determinant expansion. Thus
$$
 T_r=2/r+O(r^{-2-\delta}),\qquad
 T_u=\tfrac12\partial_u\tau-\frac{C:N}{2r^2}
                -\frac{\operatorname{div}_q B}{r^2}+O(r^{-2-\delta}),
 \tag{20}
$$
with $B$ raised by $q$ in the divergence. In particular $T_u=O(r^{-1-\delta})$. The inverse in (13) now gives
$$
 G(\mathcal H,\mathcal H)=4/r^2-4A/r^3-4T_u/r+o(r^{-3}).
 \tag{21}
$$

For completeness the same formula, with right side evaluated at $(w,R,y)$, holds on the graphs (16). To see this, introduce local coordinates $\bar u=u-f_R(y)$ and $\bar r=r-g_R(y)$ freezing the functions of $y$ for each sphere. At the graph point the $a,b$ covariant block is unchanged, the mixed components change by $G_{ab}\partial_A(f_R,g_R)^b=O(R^{-\delta})$, and the angular block changes by $O(R^{-\delta})$ in unscaled coordinates, also after a $\bar u$ or $\bar r$ derivative. Thus the inverse normal block changes by $O(R^{-2-\delta})$ by the Schur complement since $G_{aA}=O(1)$ and $\gamma^{-1}=O(R^{-2})$. Each log determinant derivative changes by $O(R^{-2-\delta})$, using $\partial_a\gamma=O(R)$. Each divergence changes by $O(R^{-2-\delta})$ as well. In detail, in the angular derivative at fixed barred coordinates the additional operator is $\partial_A f_R\,\partial_u+\partial_A g_R\,\partial_r$, which applied to $G_{aB}$ is $O(R^{-\delta})$ and applied to $\gamma$ is $O(R^{1-\delta})$. The angular derivatives of the added mixed and angular components are $O(R^{-\delta})$ by (16). Inserting these bounds in $\gamma^{-1}G_a$ and its angular divergence gives the stated error. Finally shifting (20) from the graph point back to $(w,R,y)$ changes $T_r,T_u$ by $O(R^{-2-\delta})$, since (18) controls the retarded-time shift of $\partial_u\tau$ and $\partial_r|_u\partial_u\tau=O(R^{-2-\delta})$. The changes in $4/r^2$ and $4A/r^3$ are $O(R^{-3-\delta})$. This proves the graph assertion without a stronger angular trace hypothesis.

The area form on either family is $R^2(1+O(R^{-1-\delta}))d\omega$ and $R_a=R+O(R^{-\delta})$. Substituting (20)–(21) into (15) therefore gives, after integration of the divergence,
$$
 m_H=\frac1{8\pi}\int\left(A+\tfrac12 R^2\partial_u\tau-\tfrac12 C:N\right)d\omega+o(1)
     =Q_R(w)-\frac1{16\pi}\int C:N\,d\omega+o(1).
$$
This proves existence on the physical luminosity spheres, as well as equality with the limit on the original coordinate spheres. No separate limit of $R^2\partial_u\tau$ was assumed.

## 7. Conclusion

Returning to the cut label $u$, we have proved
$$
 M_B(G;u)=Q(u)-\frac1{16\pi}\int C:N\,d\omega .
$$
The last term tends to zero at both ends by the global bounds in §1. Equations (11) and (12) give both claimed endpoints and exactly the asserted loss formula, since the shear derivative term cancels. The integrable bound on $|N|^2$ also gives
$$
 m_0-m\cosh\chi=\frac1{32\pi}\int_{-∞}^{+∞}\int_{S^2}|N|_q^2\,d\omega\,du\ \ge 0 .
$$
This proves the recoil inequality in the initial rest frame.
