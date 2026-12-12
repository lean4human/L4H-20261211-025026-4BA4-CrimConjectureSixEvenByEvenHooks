import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hEmpty := h ([] : List ℕ) (by simp) (by simp)
  obtain ⟨r, c, _, _, _, _, hHook⟩ := hEmpty.mp rfl
  cases hHook
