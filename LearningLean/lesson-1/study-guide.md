# Lesson 1 Study Guide

Basics only. Server setup: [`../../setup/server-setup.md`](../../setup/server-setup.md).  
Full concept log: [`../../lean_4_study_guide.md`](../../lean_4_study_guide.md) (updated after every lesson Q&A).

**Remote file:** `/home/thiwanka/new_project/LearningLean/lesson-1/starter.lean`  
**Local copy:** `lessons/lesson-1/starter.lean`

---

## Concepts

### Comments
- `--` single-line
- `/- ... -/` multi-line

### `def`
```lean
def hello := "world"
```
Creates a named value. Lean infers the type `String`.

Same thing with an **explicit** type (like `: Nat` in Lesson 2):
```lean
def hello : String := "world"
```
Pattern: `def name : Type := value`

**When to write the type:** not required if Lean can infer it. Write it when you want clarity, documentation, or to catch mistakes (wrong value vs intended type). Early lessons sometimes write types just for teaching.

**How Lean decides (inference):** it looks at the **value** (and surrounding context) and works out a type that fits.
- `"world"` → must be `String`
- `2` alone → defaults to **`Nat`** (not `Int` or `Float`)
- Want another numeric type? Tell Lean: `def b : Int := 2` or `def c : Float := 2` or `(2 : Int)`
- If several types could fit and Lean can’t choose → error; write `: Type` explicitly.

### `#` commands
| Command | Asks |
|---------|------|
| `#check hello` | What **type**? → `String` |
| `#eval hello` | What **value**? → `"world"` |

`#` = one-off command, not a lasting definition.

### Tiny proof: `example` + `by` + `rfl`
```lean
example : 2 = 2 := by
  rfl
```

- `example` — anonymous claim (no reusable name); not a keyword called `proof`
- `:= by` — enter tactic mode
- Indent tactics under `by`
- `rfl` — reflexivity: sides equal after Lean computes / unfolds

---

## File

```lean
def hello := "world"
#check hello
#eval hello
example : 2 = 2 := by
  rfl
```

**Check:** Infoview on `#check` / `#eval` / `rfl`.

**Next:** Lesson 2 — `rfl` with computation, then `exact`.
