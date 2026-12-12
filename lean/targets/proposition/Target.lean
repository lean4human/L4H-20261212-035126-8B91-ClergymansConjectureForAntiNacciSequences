import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (hk : 1 < k),
    let source (X Y : ℕ → ℕ) : Prop :=
      X 0 = 0 ∧
      Y 0 = 0 ∧
      StrictMono X ∧
      StrictMono Y ∧
      (∀ x : ℕ, 0 < x →
        ((∃ n : ℕ, 0 < n ∧ X n = x) ↔ ¬ ∃ m : ℕ, 0 < m ∧ Y m = x)) ∧
      (∀ n : ℕ, X (n + 1) = ∑ j : Fin k, Y (k * n + j.val + 1))
    ∃ X Y : ℕ → ℕ, source X Y ∧
      (∀ U V : ℕ → ℕ, source U V → U = X ∧ V = Y) ∧
      ∃ Q : Type, ∃ _ : Fintype Q, ∃ machine : DFA (Fin k) Q, ∃ output : Q → ℤ,
        ∀ n : ℕ, 0 < n →
          output (machine.eval ((Nat.digits k n).reverse.map fun d =>
            ⟨d % k, Nat.mod_lt d (lt_trans Nat.zero_lt_one hk)⟩)) =
            (X n : ℤ) - ((k * k + 1 : ℕ) : ℤ) * (n : ℤ)
