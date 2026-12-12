import Rainbow

/-! A comparison with the five-fourths scale. This addendum uses no
theorem about any other family of graphs. -/
open Filter Finset Real
namespace Rainbow.ChainRate

theorem above_five_fourths {W : Type*} {X : Finset W} {G : W → W → Prop}
    (order : Order X G) (M : ℝ) (hm : 0 ≤ M) :
    ∀ᶠ k : ℕ in atTop, ∃ N : ℕ, IsLeast {n | Graph.Universal X G k n} N ∧
      M*(k:ℝ)^((5:ℝ)/4) < N ∧ M*N < (k:ℝ)^((4:ℝ)/3) := by
  obtain ⟨L,pos,ev⟩ := order
  have logs : Tendsto (fun k : ℕ => log k) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have rat : Tendsto (fun k : ℕ => (k:ℝ)/(log k)^4) atTop atTop := by
    refine ((tendsto_exp_div_pow_atTop 4).comp logs).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with k hk
    simp only [Function.comp_apply,exp_log (Nat.cast_pos.mpr hk)]
  filter_upwards [ev,regular,rat.eventually (eventually_ge_atTop ((M*L)^12)),
    between (X := X) (G := G) ⟨L,pos,ev⟩ M hm] with k e h large sep
  obtain ⟨N,p,lo,_⟩ := e
  obtain ⟨n,best,_,upper⟩ := sep
  have same : n = N := best.unique p
  subst n
  refine ⟨N,p,lt_of_le_of_lt ?_ lo,upper⟩
  have hl := h.lower
  have hk := h.pos
  have hr : 0 < rate k := by linarith only [h.one]
  rw [le_div_iff₀ (by positivity : (0:ℝ) < L),mul_right_comm]
  apply le_of_pow_le_pow_left₀ (by decide : (12:ℕ) ≠ 0) hr.le
  rw [mul_pow,← Real.rpow_mul_natCast (by positivity),
    show (5:ℝ)/4 * (↑(12:ℕ):ℝ) = (↑(15:ℕ):ℝ) by norm_num,Real.rpow_natCast]
  have eq : rate k ^ 3 * log k = (k:ℝ)^4 := by
    unfold rate
    rw [mul_pow,mul_assoc,h.eq]
    ring
  have el := (le_div_iff₀ (by positivity : 0 < (log k)^4)).mp large
  apply le_of_mul_le_mul_right _ (by positivity : 0 < (log k)^4)
  linarith only [congrArg (fun x : ℝ => x^4) eq,
    mul_le_mul_of_nonneg_right el (by positivity : 0 ≤ (k:ℝ)^15)]

theorem chain_window (M : ℝ) (hm : 0 ≤ M) :
    ∀ᶠ k : ℕ in atTop, ∃ N : ℕ, IsLeast {n | Graph.Universal univ Graph.Chain k n} N ∧
      M*(k:ℝ)^((5:ℝ)/4) < N ∧ M*N < (k:ℝ)^((4:ℝ)/3) :=
  above_five_fourths (family_order chain_member) M hm
end Rainbow.ChainRate
