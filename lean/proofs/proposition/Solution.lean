-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S1.Recurrence.AntiRecurrenceAutomaticity

open D5.S1.Recurrence

private theorem automaticOfEqualBase {base k : ℕ} {hBase : 1 < base} {hk : 1 < k}
    {f : ℕ → ℤ} (h : base = k)
    (hAutomatic : AntiRecurrenceAutomaticity.Automatic base hBase f) :
    AntiRecurrenceAutomaticity.Automatic k hk f := by
  subst k
  exact hAutomatic

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k hk
  let coefficients : Fin k → ℕ := fun _ => 1
  have hPositive : ∀ j, 0 < coefficients j := fun _ => Nat.zero_lt_one
  obtain ⟨X, Y, hSource, hUnique, hAutomatic⟩ :=
    AntiRecurrenceAutomaticity.result k coefficients hk hPositive
  refine ⟨X, Y, ⟨hSource.zeroA, hSource.zeroB, hSource.monoA, hSource.monoB,
    hSource.partition, ?_⟩, ?_, ?_⟩
  · intro n
    simpa [coefficients] using hSource.recurrence n
  · intro U V hOther
    obtain ⟨hU0, hV0, hU, hV, hPartition, hRecurrence⟩ := hOther
    apply hUnique U V
    refine ⟨hU0, hV0, hU, hV, hPartition, ?_⟩
    intro n
    simpa [coefficients] using hRecurrence n
  · have hTrace : AntiRecurrenceAutomaticity.trace k coefficients = k := by
      simp [AntiRecurrenceAutomaticity.trace, coefficients]
    have hSpecialized := automaticOfEqualBase (hk := hk) hTrace hAutomatic
    unfold AntiRecurrenceAutomaticity.Automatic at hSpecialized
    obtain ⟨Q, hFinite, machine, hEval⟩ := hSpecialized
    refine ⟨Q, hFinite, machine.toDFA, machine.output, ?_⟩
    intro n _hn
    have hAt := hEval n
    change machine.output (machine.toDFA.eval ((Nat.digits k n).reverse.map fun d =>
      ⟨d % k, Nat.mod_lt d (lt_trans Nat.zero_lt_one hk)⟩)) =
      AntiRecurrenceAutomaticity.discrepancy k coefficients X n at hAt
    simpa only [AntiRecurrenceAutomaticity.discrepancy, AntiRecurrenceAutomaticity.slope,
      hTrace] using hAt
