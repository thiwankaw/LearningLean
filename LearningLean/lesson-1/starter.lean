-- A value we define ourselves
def hello := "world"

-- Ask Lean: what type is hello?
#check hello

-- Ask Lean: compute hello
#eval hello

-- Tiny proof: 2 equals 2 (no assumptions needed)
example : 2 = 2 := by
  rfl
