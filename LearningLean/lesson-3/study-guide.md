# Lesson 3 Study Guide

Tactic: **`rw`** (rewrite). Server setup: [`../../setup/server-setup.md`](../../setup/server-setup.md).

**Remote:** `/home/thiwanka/new_project/LearningLean/lesson-3/starter.lean`  
**Local:** `lessons/lesson-3/starter.lean`

**Resume point:** Lesson 2 done (`rfl`, `exact h`). Now rewrite goals with equalities.

---

## What `rw` does
`rw [h]` = **rewrite** the goal using equality `h`.

If `h : a = b` and the goal is `⊢ a = c`, then `rw [h]` turns it into `⊢ b = c` (replace `a` with `b`).

Watch the Infoview **before** and **after** each `rw`.

### Anatomy of `rw [h1]`
| Piece | Meaning |
|-------|---------|
| `rw` | Rewrite tactic |
| `[h1]` | List of equalities to use (here just one: hypothesis `h1`) |

With `h1 : a = b`, Lean finds `a` in the goal and replaces it with `b` (left → right of the equality).

You can later write `rw [h1, h2]` to apply several rewrites in one line.

**Why `[]`?** `rw` takes a **list** of equalities. Even for one item you write `[h1]`. Several: `rw [h1, h2]`.

---

## Pattern
```lean
example (a b c : Nat) (h1 : a = b) (h2 : b = c) : a = c := by
  rw [h1]   -- ⊢ a = c  →  ⊢ b = c
  exact h2  -- goal matches h2
```

Sometimes after rewrites both sides match and `rfl` closes (or Lean closes automatically).

---

## Study order
1. Open remote `lesson-3/starter.lean`, Infoview on.
2. Step through example 1 line by line.
3. Fill example 2 (`sorry` → `rw` / `exact`).
4. Then challenge with `+ 1` (rewriting inside a larger expression).
