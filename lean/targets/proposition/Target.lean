import Mathlib

def wishpool_target_prop : Prop :=
  let Qubit := Fin 2
  let LocalInput := Qubit × Qubit
  let Amplitudes := Qubit → Qubit → ℂ
  let LocalOperator := Qubit → LocalInput → ℂ
  let squaredNorm : Amplitudes → ℝ :=
    fun amplitudes =>
      (Finset.univ : Finset LocalInput).sum
        (fun index => ‖amplitudes index.1 index.2‖ ^ 2)
  let output : LocalOperator → LocalOperator → Amplitudes → Amplitudes :=
    fun alice bob amplitudes i j =>
      (Finset.univ : Finset LocalInput).sum (fun a =>
        (Finset.univ : Finset LocalInput).sum (fun b =>
          alice i a * bob j b * amplitudes a.1 b.1 * amplitudes a.2 b.2))
  ∀ alice bob : LocalOperator,
    (∀ amplitudes : Amplitudes, squaredNorm amplitudes = 1 →
      ∃ scalar : ℂ, ∀ i j : Qubit,
        output alice bob amplitudes i j = (if i = j then scalar else 0)) →
    ∀ amplitudes : Amplitudes, squaredNorm amplitudes = 1 →
      squaredNorm (output alice bob amplitudes) = 0
