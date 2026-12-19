# PC-5847: Bondi Mass Limits and Bondi Mass Loss Law for Nonlinear Perturbations of Subextremal Kerr Black Holes with Recoil

Complete mathematical proof, exact integer tensor verification script, and Lean 4.35.0 companion formalization for **PC-5847** (*Bondi mass limits and Bondi mass loss law for nonlinear perturbations of subextremal Kerr black holes with recoil*, proving Conjecture 13.8 of P. Hintz `arXiv:2606.28253v2` directly from Theorem 13.1).

## Main Result

Under the exact hypotheses and partially polyhomogeneous stability conclusions of P. Hintz (`arXiv:2606.28253v2`, Theorem 13.1) for small vacuum initial data perturbing a subextremal Kerr black hole $b_0 = (m_0, a_0)$ ($|a_0| < m_0$) with zero initial ADM linear momentum and relaxing to final Kerr parameters $b = (m, a)$ with asymptotic Lorentz boost $S$ (rapidity $\chi = \frac{1}{2}\|S\|_{L^\infty}$), along the level cuts $u = t_*$ of the initial rest-frame retarded optical foliation on $\mathscr I^+$ the geometric Bondi energy $M_B(\phi_S^* g; u)$ (defined as the luminosity-sphere Hawking-mass limit along outgoing null hypersurfaces ending on $\mathscr I^+ \cap \{t_* = u\}$) exists for every $u \in \mathbb R$, is continuously differentiable, and satisfies (`PROOF.md` §§1–7):
$$\lim_{u \to -\infty} M_B(\phi_S^* g; u) = m_0, \qquad \lim_{u \to +\infty} M_B(\phi_S^* g; u) = m \cosh\chi,$$
$$\frac{d}{du} M_B(\phi_S^* g; u) = -\frac{1}{32\pi} \int_{S^2} \left|r \partial_{t_*} \pi_0(\phi_S^* h)\big|_{\mathscr I^+}\right|_q^2 \, d\omega \le 0.$$
Integrating over $u \in (-\infty, +\infty)$ yields the exact radiated-energy balance and recoil inequality
$$m \cosh\chi = m_0 - \frac{1}{32\pi} \int_{-\infty}^{+\infty} \int_{S^2} |N|_q^2 \, d\omega \, du \le m_0.$$

## Proof Architecture (`PROOF.md` §§1–7)

1. **Corner decay without assuming Conjecture 13.7 (§1)**: Extracts uniform conormal bounds for $G = \phi_S^* g$ across the past null corner $I^0 \cap \mathscr I^+$, the exterior null face $\mathscr I^+$, and the boosted timelike/Kerr corner $\iota^+ \cap K_+$ directly from Hintz Theorem 13.1 (noting that the single $(1, 1)$ log term on $\iota^+$ is supported on $\operatorname{supp} d\chi_K$, disjoint from both $\mathscr I^+$ and $K_+$).
2. **Linearized rest-frame charge transport and ordered corner limits (§§2–4)**: Tracks the flat-background linearized ADM surface charge $Q_R(u)$ for the fixed initial rest-frame time translation $\partial_t$. The nonlinear vacuum Einstein equations bound $|Q_R'(u)| \lesssim (1 + u^2)^{-1}$ uniformly in $R$ and give $\lim_{R \to \infty} Q_R'(u) = \frac{1}{16\pi}\frac{d}{du}\int_{S^2} C:N\,d\omega - \frac{1}{32\pi}\int_{S^2} |N|_q^2\,d\omega$. Stokes transport to $u = -cR$ gives $Q(-\infty) = m_0$, while Stokes transport into the primed Kerr cone $u' = K r'$ keeping $X' = \Lambda\partial_t$ fixed gives $Q(+\infty) = m (\Lambda\partial_t)^{0'} = m\cosh\chi$ upon taking $R \to \infty$ first and $K \to \infty$ second (`RetardedEnergy.transport_limit`).
3. **Luminosity-sphere Hawking mass for arbitrarily small decay gaps $\epsilon_0 > 0$ (§§5–7)**: Solves the terminal characteristic eikonal ODE from $\mathscr I^+ \cap \{t_* = u\}$ inward to construct physical outgoing null cones and luminosity spheres. Using the pointwise linearized conservation identity $\partial_u^2 \tau = O(r^{-2})$ (Eq. (18)) to control graph time shifts even when $0 < \delta \le 1/2$, we prove $M_B(G; u) = Q(u) - \frac{1}{16\pi}\int_{S^2} C:N\,d\omega$. Since $|\int_{S^2} C:N\,d\omega| \lesssim \langle u\rangle^{-1} \to 0$ as $u \to \pm\infty$, both endpoint limits agree with $Q(\pm\infty)$ and differentiation cancels the $\frac{1}{16\pi}\frac{d}{du}\int C:N$ term identically (`RetardedEnergy.bondi_balance`, `recoil_bound`).

## Repository Contents & Verification Scope

- [`PROOF.md`](PROOF.md): Complete self-contained mathematical proof (§§1–7).
- [`PC5847.lean`](PC5847.lean): Auxiliary Lean 4.35.0 / Mathlib formalization of 6 supporting analytic and algebraic theorems (`transport_limit`, `polarization`, `cut_limit`, `charge_primitive`, `bondi_balance`, `recoil_bound`), verified with `-DwarningAsError=true` and standard axioms `[propext, Classical.choice, Quot.sound]` only.
- [`verify_pc5847.py`](verify_pc5847.py): Pure Python standard-library exact integer tensor verifier checking 100 symmetric Hessian divergence tests and 120 null affine-profile Ricci/Einstein polarization tests matching the $(16\pi)^{-1}\partial_u(C:N) - (32\pi)^{-1}|N|^2$ balance law.
- [`check_lean.sh`](check_lean.sh), [`lakefile.toml`](lakefile.toml), [`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json): Portable Lean 4.35.0 build configuration.
- [`outputs/verification_output.txt`](outputs/verification_output.txt): Recorded verification output.
- [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) & [`trace/session_trace.jsonl`](trace/session_trace.jsonl): Chronological session overview and redacted UTC event trajectory.
- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 integrity manifest.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc5847.py
shasum -a 256 -c SHA256SUMS.txt
```
