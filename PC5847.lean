import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Analytic part of the argument for the energy on retarded cuts.
The geometric input consists of a bound and limit for the cylinder densities,
the two finite-radius charges, and a shear correction with known derivative.
No statement about existence of a vacuum spacetime is formalized here.
-/

open MeasureTheory Filter Topology Set

namespace RetardedEnergy

/-- Transfer the rest-frame charge without interchanging the two limits.
For each fixed cone parameter K the transport error vanishes with radius.
Only the residual cone error has to vanish as K increases. -/
theorem transport_limit
    {Q : ℕ → ℝ} {error : ℕ → ℕ → ℝ} {residual : ℕ → ℝ} {m χ : ℝ}
    (hc : Tendsto residual atTop (𝓝 0))
    (hr : ∀ K, Tendsto (error K) atTop (𝓝 0))
    (hb : ∀ᶠ K in atTop, ∀ᶠ R in atTop,
      |Q R - m * Real.cosh χ| ≤ error K R + residual K) :
    Tendsto Q atTop (𝓝 (m * Real.cosh χ)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨K, hK, small⟩ := (hb.and (hc.eventually (gt_mem_nhds (half_pos hε)))).exists
  filter_upwards [hK, (hr K).eventually (gt_mem_nhds (half_pos hε))] with R bound tiny
  rw [Real.dist_eq]
  exact lt_of_le_of_lt bound ((add_lt_add tiny small).trans_eq (add_halves ε))

/-- The two polarizations are the first row of a symmetric traceless matrix.
The quadratic Ricci coefficient minus the derivative of half the contraction
leaves minus one quarter of the squared norm of the news. -/
theorem polarization (a b p q d e : ℝ) :
    (a*d + b*e + (p^2 + q^2)/2) - (p*p + a*d + q*q + b*e)
      = -(p^2 + q^2 + q^2 + (-p)^2)/4 := by
  ring

/-- A sequence of cylinders can have moving ends. Its derivatives are
extended by zero outside their respective intervals. -/
theorem cylinder_limit
    {F : ℕ → ℝ → ℝ} {f B : ℝ → ℝ} {a b : ℕ → ℝ} {A Z : ℝ}
    (hB : Integrable B)
    (hm : ∀ n, AEStronglyMeasurable (F n) volume)
    (hb : ∀ n u, ‖F n u‖ ≤ B u)
    (hl : ∀ u, Tendsto (fun n => F n u) atTop (𝓝 (f u)))
    (ha : Tendsto a atTop (𝓝 A)) (hz : Tendsto b atTop (𝓝 Z))
    (hbal : ∀ n, b n = a n + ∫ u, F n u) :
    Z = A + ∫ u, f u ∧
    ∀ v : ℝ, Tendsto (fun n => a n + ∫ u in Iic v, F n u)
      atTop (𝓝 (A + ∫ u in Iic v, f u)) := by
  have full := tendsto_integral_of_dominated_convergence B hm hB
    (fun n => ae_of_all _ (hb n)) (ae_of_all _ hl)
  constructor
  · have he : b = fun n => a n + ∫ u, F n u := funext hbal
    rw [he] at hz
    exact tendsto_nhds_unique hz (ha.add full)
  · intro v
    exact ha.add (tendsto_integral_of_dominated_convergence B
      (fun n => (hm n).restrict) hB.integrableOn
      (fun n => ae_of_all _ (hb n)) (ae_of_all _ hl))

/-- Differentiate a primitive with a lower endpoint at negative infinity. -/
theorem primitive {f : ℝ → ℝ} (hf : Integrable f) (hc : Continuous f) (v : ℝ) :
    HasDerivAt (fun w => ∫ u in Iic w, f u) (f v) v := by
  have hd := intervalIntegral.integral_hasDerivAt_right
    (a := v) (b := v) hf.intervalIntegrable
    hc.stronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt
  apply (hd.const_add (∫ u in Iic v, f u)).congr_of_eventuallyEq
  exact Eventually.of_forall fun w => by
    change (∫ u in Iic w, f u) = (∫ u in Iic v, f u) + ∫ u in v..w, f u
    rw [← intervalIntegral.integral_Iic_sub_Iic hf.integrableOn hf.integrableOn]
    ring

/-- E is the angular integral of squared news. J is the angular integral of
the contraction of shear with news. D is the analogous contraction with
the time derivative of news. The finite radius balances, asymptotic
geometry and angular differentiations enter through the hypotheses. -/
theorem bondi_balance
    {F : ℕ → ℝ → ℝ} {f B J E D : ℝ → ℝ} {a b : ℕ → ℝ} {m₀ m χ : ℝ}
    (hB : Integrable B)
    (hm : ∀ n, AEStronglyMeasurable (F n) volume)
    (hb : ∀ n u, ‖F n u‖ ≤ B u)
    (hl : ∀ u, Tendsto (fun n => F n u) atTop (𝓝 (f u)))
    (ha : Tendsto a atTop (𝓝 m₀))
    (hz : Tendsto b atTop (𝓝 (m * Real.cosh χ)))
    (hbal : ∀ n, b n = a n + ∫ u, F n u)
    (hc : Continuous f)
    (hquad : ∀ u, f u = (D u / 2 + E u / 4) / (8 * Real.pi))
    (hj : ∀ u, HasDerivAt J (E u + D u) u)
    (hneg : Tendsto J atBot (𝓝 0)) (hpos : Tendsto J atTop (𝓝 0))
    (hE : ∀ u, 0 ≤ E u) :
    ∃ M : ℝ → ℝ,
      (∀ v, Tendsto (fun n => a n + (∫ u in Iic v, F n u) - J v / (16 * Real.pi))
        atTop (𝓝 (M v))) ∧
      Tendsto M atBot (𝓝 m₀) ∧ Tendsto M atTop (𝓝 (m * Real.cosh χ)) ∧
      (∀ v, HasDerivAt M (-(E v / (32 * Real.pi))) v) ∧
      Antitone M ∧ m * Real.cosh χ ≤ m₀ := by
  obtain ⟨hend, hcuts⟩ := cylinder_limit hB hm hb hl ha hz hbal
  have hf : Integrable f := hB.mono' hc.aestronglyMeasurable
    (ae_of_all _ fun u => le_of_tendsto (hl u).norm
      (Eventually.of_forall fun n => hb n u))
  let M := fun v => m₀ + (∫ u in Iic v, f u) - J v / (16 * Real.pi)
  have hm₀ : Tendsto M atBot (𝓝 m₀) := by
    have hp : Tendsto (fun v => ∫ u in Iic v, f u) atBot (𝓝 0) :=
      tendsto_integral_Iic_zero tendsto_id
    simpa only [zero_div, add_zero, sub_zero] using
      ((hp.const_add m₀).sub (hneg.div_const (16 * Real.pi)))
  have hm₁ : Tendsto M atTop (𝓝 (m * Real.cosh χ)) := by
    have hp : Tendsto (fun v => ∫ u in Iic v, f u) atTop (𝓝 (∫ u, f u)) :=
      (aecover_Iic tendsto_id).integral_tendsto_of_countably_generated hf
    rw [hend]
    simpa only [zero_div, sub_zero] using
      ((hp.const_add m₀).sub (hpos.div_const (16 * Real.pi)))
  have hd : ∀ v, HasDerivAt M (-(E v / (32 * Real.pi))) v := by
    intro v
    apply (((primitive hf hc v).const_add m₀).sub
      ((hj v).div_const (16 * Real.pi))).congr_deriv
    rw [hquad]
    ring
  have hmono : Antitone M := by
    apply antitone_of_deriv_nonpos (fun v => (hd v).differentiableAt)
    intro v
    rw [(hd v).deriv]
    exact neg_nonpos.mpr (div_nonneg (hE v) (mul_nonneg (by norm_num) Real.pi_pos.le))
  refine ⟨M, fun v => (hcuts v).sub_const _, hm₀, hm₁, hd, hmono, ?_⟩
  apply le_of_tendsto hm₁
  exact Eventually.of_forall fun v => ge_of_tendsto hm₀
    ((eventually_le_atBot v).mono fun _ h => hmono h)

/-- Integrate the mass-loss law over the whole real line. -/
theorem total_radiation {M E : ℝ → ℝ} {m₀ m χ : ℝ}
    (h : ∀ v, HasDerivAt M (-(E v / (32 * Real.pi))) v)
    (hi : Integrable E)
    (ha : Tendsto M atBot (𝓝 m₀))
    (hb : Tendsto M atTop (𝓝 (m * Real.cosh χ))) :
    m₀ - m * Real.cosh χ = (∫ u, E u) / (32 * Real.pi) := by
  have he := integral_of_hasDerivAt_of_tendsto
    (f' := fun u => -(E u / (32 * Real.pi))) h (hi.div_const _).neg ha hb
  simp only [integral_neg, integral_div] at he
  linarith

#print axioms transport_limit
#print axioms polarization
#print axioms cylinder_limit
#print axioms primitive
#print axioms bondi_balance
#print axioms total_radiation

end RetardedEnergy
