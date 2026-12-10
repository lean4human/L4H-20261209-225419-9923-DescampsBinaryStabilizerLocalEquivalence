-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Information.BinaryStabilizerLocalInequivalence

open D5.S3.Quantum.Information

private theorem descamps_pauliSet_eq :
    descampsPauliSet = BinaryStabilizerLocalInequivalence.pauliSet := by
  apply Set.ext
  intro A
  simp only [descampsPauliSet, BinaryStabilizerLocalInequivalence.pauliSet,
    Set.mem_setOf_eq]
  constructor
  · rintro ⟨c, hc, h | h | h | h⟩
    · exact ⟨c, hc, .I, h⟩
    · exact ⟨c, hc, .X, h⟩
    · exact ⟨c, hc, .Y, h⟩
    · exact ⟨c, hc, .Z, h⟩
  · rintro ⟨c, hc, p, h⟩
    refine ⟨c, hc, ?_⟩
    cases p with
    | I => exact Or.inl h
    | X => exact Or.inr (Or.inl h)
    | Y => exact Or.inr (Or.inr (Or.inl h))
    | Z => exact Or.inr (Or.inr (Or.inr h))

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply BinaryStabilizerLocalInequivalence.result
  intro N ψ hψ
  obtain ⟨φ, hφ, hEquiv⟩ := h N ψ hψ
  rw [descamps_pauliSet_eq] at hφ
  exact ⟨φ, hφ, hEquiv⟩
