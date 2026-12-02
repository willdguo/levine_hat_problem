import Levine.FiveHatThirdJointBlocks.Group08

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_1_13 : LocalRow 1 13 := by decide +kernel
theorem local_1_14 : LocalRow 1 14 := by decide +kernel
theorem local_2_0 : LocalRow 2 0 := by decide +kernel
theorem local_2_1 : LocalRow 2 1 := by decide +kernel
theorem inv_74 : InverseRow 74 := by decide +kernel
theorem inv_75 : InverseRow 75 := by decide +kernel
theorem inv_76 : InverseRow 76 := by decide +kernel
theorem inv_77 : InverseRow 77 := by decide +kernel
theorem inv_78 : InverseRow 78 := by decide +kernel
theorem inv_79 : InverseRow 79 := by decide +kernel
theorem inv_80 : InverseRow 80 := by decide +kernel
theorem inv_81 : InverseRow 81 := by decide +kernel
theorem support_10 : Support 10 := by decide +kernel
theorem support_11 : Support 11 := by decide +kernel

theorem facts_9 : ∀ i : Fin 16, Facts (index 9 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_9 : ∀ i : Fin 16, Alignment (index 9 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_9 : RawTest 9 := by decide +kernel
theorem hash_9 : HashTest 9 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
