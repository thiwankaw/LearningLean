-- Lesson 3: rw — rewrite the goal using an equality hypothesis

-- Warm-up from Lesson 2 (exact)
example (a b : Nat) (h : a = b) : a = b := by
  exact h

-- 1) Rewrite once, then exact
-- Goal starts as ⊢ a = c
-- After rw [h1], goal becomes ⊢ b = c  (a replaced by b)
example (a b c : Nat) (h1 : a = b) (h2 : b = c) : a = c := by
  rw [h1]
  exact h2

-- 2) Your turn: replace sorry with tactics (same pattern as example 1)
example (x y z : Nat) (h1 : x = y) (h2 : y = z) : x = z := by
  sorry

-- 3) Challenge: rewrite inside x + 1 / z + 1
-- Walk through with Infoview; replace sorry when ready
theorem challenge (x y z : Nat) (h1 : x = y) (h2 : y = z) : x + 1 = z + 1 := by
  sorry
