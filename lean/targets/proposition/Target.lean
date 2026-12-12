import Mathlib

def wishpool_target_prop : Prop :=
  let representedAtDepth (depth : ℕ) : Set (ℕ × ℕ) :=
    Nat.rec (motive := fun _ => Set (ℕ × ℕ))
      ({(2, 1)} : Set (ℕ × ℕ))
      (fun _ previous =>
        previous ∪
          {entry | ∃ left ∈ previous, ∃ right ∈ previous,
            entry.2 = left.2 + right.2 ∧
              (entry.1 = left.1 + right.1 ∨ entry.1 = left.1 * right.1)})
      depth
  let leafCounts (value : ℕ) : Set ℕ :=
    {count | ∃ depth : ℕ, (value, count) ∈ representedAtDepth depth}
  ∀ m r : ℕ, 1 ≤ r →
    IsLeast (leafCounts ((2 : ℕ) ^ m * 6 ^ r)) (m + 3 * r) ∧
      IsLeast (leafCounts ((2 : ℕ) ^ m * 10 ^ r)) (m + 4 * r)
