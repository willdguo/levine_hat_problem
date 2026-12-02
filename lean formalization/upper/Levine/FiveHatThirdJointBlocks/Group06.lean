import Levine.FiveHatThirdJointBlocks.Group05

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_1_4 : LocalRow 1 4 := by decide +kernel
theorem local_1_5 : LocalRow 1 5 := by decide +kernel
theorem local_1_6 : LocalRow 1 6 := by decide +kernel
theorem inv_49 : InverseRow 49 := by decide +kernel
theorem inv_50 : InverseRow 50 := by decide +kernel
theorem inv_51 : InverseRow 51 := by decide +kernel
theorem inv_52 : InverseRow 52 := by decide +kernel
theorem inv_53 : InverseRow 53 := by decide +kernel
theorem inv_54 : InverseRow 54 := by decide +kernel
theorem inv_55 : InverseRow 55 := by decide +kernel
theorem inv_56 : InverseRow 56 := by decide +kernel
theorem inv_57 : InverseRow 57 := by decide +kernel
theorem support_7 : Support 7 := by decide +kernel

theorem facts_6 : ∀ i : Fin 16, Facts (index 6 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_6 : ∀ i : Fin 16, Alignment (index 6 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_6 : RankTest 6 := by decide +kernel
theorem raw_6 : RawTest 6 := by decide +kernel
theorem hash_6 : HashTest 6 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
