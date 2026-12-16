-- Lesson 2: rfl with computation, and when rfl is not enough

-- 1) Same as Lesson 1: identical sides
example : 2 = 2 := by
  rfl

-- 2) rfl after Lean computes
example : 2 + 2 = 4 := by
  rfl

-- 3) rfl after unfolding a def
-- Use Nat (built into Lean). ℕ needs Mathlib; we have not imported it here.
def two : Nat := 2

example : two = 2 := by
  rfl

-- 4) Try this yourself: replace sorry with rfl
example : (1 + 1) + 1 = 3 := by
  rfl

-- 5) PREVIEW (do not expect rfl to work here yet)
-- Uncomment the next example later and watch rfl fail in the Infoview.
-- We will fix it with exact in this lesson.
--
example (a b : Nat) (h : a = b) : a = b := by
  exact h
