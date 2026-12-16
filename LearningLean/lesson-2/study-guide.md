# Lesson 2 Study Guide

`rfl` with computation; then `exact`. Server setup: [`../../setup/server-setup.md`](../../setup/server-setup.md).

**Remote file:** `/home/thiwanka/new_project/LearningLean/lesson-2/starter.lean`  
**Local copy:** `lessons/lesson-2/starter.lean`

**Paused:** end of day — resume tomorrow.  
**Resume next:** confirm example 5 is `exact h` (no errors), then start **Lesson 3** (`rw`).

---

## Goals
1. `rfl` after Lean **computes** (`2 + 2 = 4`)
2. `rfl` after **unfolding** a `def` (`two = 2`)
3. Replace `sorry` with `rfl` (correct for example 4)
4. See where `rfl` fails; learn `exact h`

---

## New bits

| Idea | Meaning |
|------|---------|
| `Nat` | Lean’s type of **natural numbers**: `0, 1, 2, 3, …` (built-in) |
| `ℕ` | Same idea, but needs **Mathlib** (`\N`). Without `import`, use `Nat` |
| `def two : Nat := 2` | “`two` is a `Nat` equal to `2`” |
| `sorry` | Unfinished proof placeholder |
| `exact h` | Goal matches hypothesis `h` exactly *(mid-lesson)* |

### What is `Nat`?
`Nat` = **natural numbers** in Lean (0, 1, 2, …).

- It is a **type** — the kind of thing numerals inhabit in `def two : Nat := 2`.
- Built into Lean core — no Mathlib import needed.
- Mathlib often writes the same type as `ℕ`. Same numbers; different spelling/setup.

### Why `: Nat` on `def two` but not on `def hello`?
You don’t **need** `: Nat` for Lean to accept it — `def two := 2` also works; Lean infers `two : Nat`.

We wrote `: Nat` **on purpose for teaching**: to show an explicit type annotation.

| Definition | Why the type is clear |
|------------|------------------------|
| `def hello := "world"` | `"world"` is obviously a `String` → Lean infers it |
| `def two := 2` | `2` defaults to `Nat` → Lean can infer it |
| `def two : Nat := 2` | Same meaning; type written out explicitly |

`: Type` after the name = “I am telling Lean the type” (optional when inference works).

### `Nat` vs `ℕ` (lesson gotcha)
Early draft used `def two : ℕ := 2` **without** importing Mathlib → red error  
(`failed to synthesize OfNat ℕ 2`).

**Fix:** use `Nat` in Mathlib-free lesson files.  
(Using `ℕ` is fine *after* `import Mathlib` or a suitable Mathlib import.)

### Can we import Mathlib?
**Yes.** The project already includes Mathlib (`lake new ... math`).

```lean
import Mathlib
def two : ℕ := 2
```

We keep early lessons **without** Mathlib on purpose: smaller surface area, faster focus on Infoview / `rfl` / `Nat`. Import later when we need `ℕ`, `ℤ`, `ring`, etc.

### Editor colors
| Color | Meaning |
|-------|---------|
| **Red** | Error — Lean rejects the declaration |
| **Yellow** | Warning — often `sorry` (“declaration uses sorry”); file still loads |

Example 4: yellow until you replace `sorry` with `rfl` (that replacement **is** correct).

---

## Study order
1. Open `starter.lean` on the remote (Infoview).
2. Examples 1–3: confirm each `rfl` closes the goal.
3. Example 4: replace `sorry` with `rfl`.
4. Later: uncomment example 5, watch `rfl` fail, use `exact h`.

---

## Reminder: `rfl` vs hypotheses
`rfl` ignores assumptions. If you need `h : a = b`, use `exact` / `rw` — not `rfl` alone.

### `exact` syntax
```lean
example (a b : Nat) (h : a = b) : a = b := by
  exact h
```
Write **`exact h`**, not bare `exact`. You must say *which* term closes the goal.

### Why `rfl` needs no `h`, but `exact` does
| Tactic | Meaning | Needs a name? |
|--------|---------|----------------|
| `rfl` | Sides equal after computing/unfolding | No — Lean checks sameness itself; ignores hypotheses |
| `exact h` | “This term proves the goal” | Yes — you must point at the proof (`h`) |

`h` is just the hypothesis’s name. `exact` always needs *some* term after it; here that term is `h`.

**Naming:** `h` is a **convention** (short for “hypothesis”), not a Lean keyword. You could write `(hab : a = b)` instead; then you’d use `exact hab`.

### What is a hypothesis?
A **hypothesis** is an **assumption you are allowed to use** in the proof — something given as true, not something you still need to prove.

In `example (a b : Nat) (h : a = b) : a = b`:
- Goal (after `:`): prove `a = b`
- Hypothesis `h`: you may assume `a = b`

Infoview shows hypotheses above the goal line (`⊢`).

### Indentation
Use **2 spaces** under `by` (Lean community default). Lean requires tactics to be indented deeper than `by`; 2 spaces is normal and recommended.

