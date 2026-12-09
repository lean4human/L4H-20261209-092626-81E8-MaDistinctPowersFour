import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finset.Card
import Mathlib.SetTheory.Cardinal.Finite

/-- The size-four extension of Ma's Theorem 1.1, asked in Remark 2.2 and §9. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : Type) [Group G] [Finite G] (A : Finset G),
    0 < n → A.card = n →
    (∀ (x : G) (k : ℕ), 2 ≤ k → k ≤ n + 1 → orderOf x ≠ k) →
    (∀ x : G, x ∈ A →
      Nat.card {y : G // y ∈ A ∧ Subgroup.zpowers y = Subgroup.zpowers x} ≤ 4) →
    ∃ a : Fin n ≃ {x : G // x ∈ A},
      ∀ i j : Fin n, (a i : G) ^ (i.val + 1) = (a j : G) ^ (j.val + 1) → i = j
