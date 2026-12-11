-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.OEISA400644

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨ρ, hρ, hLargest, _, hRoot, hSpec, hPos, hAll⟩ :=
    D5.S1.Recurrence.OEISA400644.result
  refine ⟨D5.S1.Recurrence.OEISA400644.sourceA, ρ, hSpec, hPos, ?_,
    hρ, hRoot, hLargest, (hAll _ hSpec).2⟩
  intro b hb
  exact (hAll b hb).1
