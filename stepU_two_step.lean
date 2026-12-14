theorem stepU_two_step (n : Int) : stepU (stepU n) = n + 4 := by
  by_cases h : n % 2 = 0
  · have h1 : (n + 3) % 2 = 1 := by omega
    have e1 : stepU n = n + 3 := by simp [stepU, h]
    have e2 : stepU (n + 3) = n + 4 := by simp [stepU, h1]
    rw [e1, e2]
  · have h1 : n % 2 = 1 := by omega
    have h2 : (n + 1) % 2 = 0 := by omega
    have e1 : stepU n = n + 1 := by simp [stepU, h]
    have e2 : stepU (n + 1) = n + 4 := by simp [stepU, h2]
    rw [e1, e2]
