import Target

private abbrev Qubit := Fin 2
private abbrev Amplitudes := Qubit → Qubit → ℂ
private abbrev Operator := Qubit → Qubit × Qubit → ℂ

private noncomputable def squaredNorm (c : Amplitudes) : ℝ :=
  ∑ a : Qubit × Qubit, ‖c a.1 a.2‖ ^ 2

private def output (A B : Operator) (c : Amplitudes) (i j : Qubit) : ℂ :=
  ∑ a : Qubit × Qubit, ∑ b : Qubit × Qubit,
    A i a * B j b * c a.1 b.1 * c a.2 b.2

private def BellLine (A B : Operator) (c : Amplitudes) : Prop :=
  ∃ s : ℂ, ∀ i j : Qubit, output A B c i j = if i = j then s else 0

private theorem scale_norm (r : ℝ) (hr : 0 ≤ r) (c : Amplitudes) :
    squaredNorm (fun i j => (r : ℂ) * c i j) = r ^ 2 * squaredNorm c := by
  simp only [squaredNorm, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr,
    mul_pow, Finset.mul_sum]

private theorem scale_output (r : ℝ) (A B : Operator) (c : Amplitudes) (i j : Qubit) :
    output A B (fun k l => (r : ℂ) * c k l) i j =
      (r : ℂ) ^ 2 * output A B c i j := by
  simp only [output, Finset.mul_sum]
  congr 1
  funext a
  congr 1
  funext b
  ring

private theorem extend_bell_line (A B : Operator)
    (hyp : ∀ c, squaredNorm c = 1 → BellLine A B c) (c : Amplitudes) :
    BellLine A B c := by
  have nonneg : 0 ≤ squaredNorm c := Finset.sum_nonneg fun _ _ => sq_nonneg _
  rcases nonneg.eq_or_lt with hz | hp
  · have hc : ∀ i j, c i j = 0 := by
      intro i j
      have h := (Finset.sum_eq_zero_iff_of_nonneg
        (s := (Finset.univ : Finset (Qubit × Qubit))) (fun a _ => sq_nonneg ‖c a.1 a.2‖)).mp
        hz.symm (i, j) (Finset.mem_univ _)
      exact norm_eq_zero.mp ((pow_eq_zero_iff (by decide : (2 : ℕ) ≠ 0)).mp h)
    exact ⟨0, fun i j => by simp [output, hc]⟩
  · let r := (Real.sqrt (squaredNorm c))⁻¹
    have hroot : 0 < Real.sqrt (squaredNorm c) := Real.sqrt_pos.2 hp
    have hr : 0 < r := inv_pos.2 hroot
    have hs : squaredNorm (fun i j => (r : ℂ) * c i j) = 1 := by
      rw [scale_norm r hr.le, show r ^ 2 = (squaredNorm c)⁻¹ by
        simp [r, inv_pow, Real.sq_sqrt hp.le], inv_mul_cancel₀ hp.ne']
    obtain ⟨s, out⟩ := hyp _ hs
    refine ⟨s / (r : ℂ) ^ 2, fun i j => ?_⟩
    have h := out i j
    rw [scale_output] at h
    have hr' : (r : ℂ) ^ 2 ≠ 0 := pow_ne_zero _ (by exact_mod_cast hr.ne')
    by_cases hij : i = j
    · simp only [ite_eq_left hij] at h ⊢
      exact (eq_div_iff hr').mpr (by simpa only [mul_comm] using h)
    · simp only [ite_eq_right hij] at h ⊢
      exact (mul_eq_zero.mp h).resolve_left hr'

private def localSquare (A : Operator) (x : Qubit → ℂ) (i : Qubit) : ℂ :=
  ∑ a : Qubit × Qubit, A i a * x a.1 * x a.2

private theorem product_output (A B : Operator) (x y : Qubit → ℂ) (i j : Qubit) :
    output A B (fun k l => x k * y l) i j = localSquare A x i * localSquare B y j := by
  simp only [output, localSquare, Finset.sum_mul]
  simp only [Finset.mul_sum]
  congr 1
  funext a
  congr 1
  funext b
  ring

private theorem outer_bell_zero (u v : Qubit → ℂ) (s : ℂ)
    (h : ∀ i j : Qubit, u i * v j = if i = j then s else 0) :
    s = 0 := by
  have h00 : u 0 * v 0 = s := by simpa using h 0 0
  have h11 : u 1 * v 1 = s := by simpa using h 1 1
  have h01 : u 0 * v 1 = 0 := by simpa using h 0 1
  have h10 : u 1 * v 0 = 0 := by simpa using h 1 0
  have hs : s * s = 0 := by
    calc
      s * s = (u 0 * v 0) * (u 1 * v 1) := congrArg₂ (· * ·) h00.symm h11.symm
      _ = (u 0 * v 1) * (u 1 * v 0) := by ring
      _ = 0 := by rw [h01, h10, zero_mul]
  exact (mul_eq_zero.mp hs).elim id id

private theorem vanishes_on_squares (A B : Operator) (h : ∀ c, BellLine A B c) :
    (∀ x i, localSquare A x i = 0) ∨ (∀ y j, localSquare B y j = 0) := by
  classical
  by_cases allA : ∀ x i, localSquare A x i = 0
  · exact Or.inl allA
  · push Not at allA
    obtain ⟨x, i, nonzero⟩ := allA
    right
    intro y j
    obtain ⟨s, hs⟩ := h (fun k l => x k * y l)
    simp only [product_output] at hs
    have hz := outer_bell_zero _ _ _ hs
    have hp : localSquare A x i * localSquare B y j = 0 := by simp [hs, hz]
    exact (mul_eq_zero.mp hp).resolve_left nonzero

private theorem alternating_operator (A : Operator) (h : ∀ x i, localSquare A x i = 0)
    (i : Qubit) :
    A i (0,0) = 0 ∧ A i (1,1) = 0 ∧ A i (1,0) = - A i (0,1) := by
  have h0 := h (fun k => if k = 0 then 1 else 0) i
  have h1 := h (fun k => if k = 1 then 1 else 0) i
  have hBoth := h (fun _ => 1) i
  simp [localSquare, Fintype.sum_prod_type] at h0 h1
  simp [localSquare, Fintype.sum_prod_type, Fin.sum_univ_two, h0, h1] at hBoth
  exact ⟨h0, h1, eq_neg_of_add_eq_zero_right (by simpa [add_comm] using hBoth)⟩

private theorem left_alternating (A B : Operator) (h : ∀ x i, localSquare A x i = 0)
    (c : Amplitudes) (i j : Qubit) :
    output A B c i j = A i (0,1) *
      (∑ b : Qubit × Qubit, B j b * (c 0 b.1 * c 1 b.2 - c 1 b.1 * c 0 b.2)) := by
  obtain ⟨h0,h1,hm⟩ := alternating_operator A h i
  simp only [output, Fintype.sum_prod_type, Fin.sum_univ_two, h0, h1, hm]
  ring

private theorem flip_output (A B : Operator) (c : Amplitudes) (i j : Qubit) :
    output A B c i j = output B A (fun k l => c l k) j i := by
  simp only [output, Fintype.sum_prod_type, Fin.sum_univ_two]
  ring

theorem wishpool_solution : wishpool_target_prop := by
  intro A B hyp c hc
  have universal : ∀ c, BellLine A B c := extend_bell_line A B hyp
  obtain ⟨s, hs⟩ := universal c
  have hz : s = 0 := by
    rcases vanishes_on_squares A B universal with left | right
    · apply outer_bell_zero (fun i => A i (0,1))
        (fun j => ∑ b : Qubit × Qubit, B j b * (c 0 b.1 * c 1 b.2 - c 1 b.1 * c 0 b.2))
      intro i j
      rw [← left_alternating A B left c i j, hs]
    · let d : Amplitudes := fun k l => c l k
      apply outer_bell_zero (fun j => B j (0,1))
        (fun i => ∑ a : Qubit × Qubit, A i a * (d 0 a.1 * d 1 a.2 - d 1 a.1 * d 0 a.2))
      intro j i
      rw [← left_alternating B A right d j i, ← flip_output A B c i j, hs]
      simp only [eq_comm (a := i) (b := j)]
  change squaredNorm (output A B c) = 0
  simp [squaredNorm, hs, hz]
