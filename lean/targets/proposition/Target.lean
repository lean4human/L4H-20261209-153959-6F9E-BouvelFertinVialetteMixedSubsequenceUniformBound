import Mathlib

/-- No three positions in increasing order have strictly decreasing values. -/
def bfvAvoids321 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ¬ ∃ i j l : Fin n, i < j ∧ j < l ∧ π l < π j ∧ π j < π i

/-- Each fiber of the label function is increasing in position order. -/
def bfvIncreasingFibers {n : ℕ} {α : Type} (π : Equiv.Perm (Fin n))
    (f : Fin n → α) : Prop :=
  ∀ i j : Fin n, i < j → f i = f j → π i < π j

/-- The root labels partition the positions into increasing fibers of size m. -/
def bfvIncreasingRootPartition {n k : ℕ} (m : ℕ) (π : Equiv.Perm (Fin n))
    (root : Fin n → Fin k) : Prop :=
  bfvIncreasingFibers π root ∧
    ∀ c : Fin k, (Finset.univ.filter (fun i : Fin n => root i = c)).card = m

/-- Count the root fibers that meet both sides of the bipartition. -/
noncomputable def bfvMixedCount {n k : ℕ} (sides : Fin n → Bool)
    (root : Fin n → Fin k) : ℕ := by
  classical
  exact (Finset.univ.filter fun c : Fin k =>
    ∃ i j : Fin n, root i = c ∧ root j = c ∧ sides i ≠ sides j).card

def wishpool_target_prop : Prop :=
  ∃ C : ℕ, ∀ m k : ℕ, 0 < m → 0 < k →
    ∀ π : Equiv.Perm (Fin (k * m)),
      bfvAvoids321 π →
      (∃ root : Fin (k * m) → Fin k, bfvIncreasingRootPartition m π root) →
      ∃ (sides : Fin (k * m) → Bool) (root : Fin (k * m) → Fin k),
        bfvIncreasingFibers π sides ∧
          bfvIncreasingRootPartition m π root ∧
          bfvMixedCount sides root ≤ C
