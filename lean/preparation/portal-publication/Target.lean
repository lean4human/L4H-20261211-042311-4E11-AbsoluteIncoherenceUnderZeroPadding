import Mathlib

def wishpool_target_prop : Prop :=
  let isDensity (d : ℕ) (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
    star A = A ∧ A.trace = 1 ∧
      ∀ x : Fin d → ℂ,
        0 ≤ (Finset.sum Finset.univ (fun i : Fin d =>
          Finset.sum Finset.univ (fun j : Fin d => star (x i) * A i j * x j))).re
  let isKIncoherent (d k : ℕ) (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
    ∃ (m : ℕ) (v : Fin m → Fin d → ℂ),
      (∀ a : Fin m, Set.ncard {i : Fin d | v a i ≠ 0} ≤ k) ∧
        ∀ i j : Fin d, A i j = Finset.sum Finset.univ (fun a : Fin m => v a i * star (v a j))
  let isAbsolutelyKIncoherent (d k : ℕ) (A : Matrix (Fin d) (Fin d) ℂ) : Prop :=
    ∀ U ∈ Matrix.unitaryGroup (Fin d) ℂ, isKIncoherent d k (U * A * star U)
  ∀ (n k : ℕ), 1 ≤ k → k ≤ n → k ≠ n - 1 →
    ∀ (ρ : Matrix (Fin n) (Fin n) ℂ), isDensity n ρ →
      let padded : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
        fun i j =>
          if hi : i.val < n then
            if hj : j.val < n then ρ ⟨i.val, hi⟩ ⟨j.val, hj⟩ else 0
          else 0
      isAbsolutelyKIncoherent n k ρ ↔ isAbsolutelyKIncoherent (n + 1) (k + 1) padded
