import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (a : Fin (m + 2) → ℝ),
    Function.Injective a →
      ∃ σ : Equiv.Perm (Fin (m + 2)),
        σ 0 = 0 ∧
          Function.Injective (fun i : Fin (m + 1) =>
            |a (σ (Fin.castSucc i)) - a (σ (Fin.succ i))|)
