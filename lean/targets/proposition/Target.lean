import Mathlib

/-- Sum the largest power at most `n` of each distinct prime divisor of `n`. -/
noncomputable def erdos878_f (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- Maximize the sum over sets of pairwise coprime integers in `[2, n]`
whose prime divisors divide `n`. The empty set is allowed. -/
noncomputable def erdos878_F (n : ℕ) : ℕ := by
  classical
  exact
    ((Finset.Icc 2 n).powerset.filter (fun A =>
      (A : Set ℕ).Pairwise Nat.Coprime ∧
        ∀ a ∈ A, ∀ p : ℕ, Nat.Prime p → p ∣ a → p ∣ n)).sup (fun A => A.sum id)

/-- The maximum of `f` over positive integers strictly below `x`. -/
noncomputable def erdos878_m (x : ℕ) : ℕ :=
  (Finset.Ico 1 x).sup erdos878_f

/-- The maximum of `F` over positive integers strictly below `x`. -/
noncomputable def erdos878_M (x : ℕ) : ℕ :=
  (Finset.Ico 1 x).sup erdos878_F

/-- The infinitely-often equality question in Erdős's equation (6). -/
def wishpool_target_prop : Prop :=
  ∀ B : ℕ, ∃ x : ℕ, max 2 B ≤ x ∧ erdos878_m x = erdos878_M x
