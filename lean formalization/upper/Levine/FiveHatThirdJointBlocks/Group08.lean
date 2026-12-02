import Levine.FiveHatThirdJointBlocks.Group07

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_1_10 : LocalRow 1 10 := by decide +kernel
theorem local_1_11 : LocalRow 1 11 := by decide +kernel
theorem local_1_12 : LocalRow 1 12 := by decide +kernel
theorem inv_66 : InverseRow 66 := by decide +kernel
theorem inv_67 : InverseRow 67 := by decide +kernel
theorem inv_68 : InverseRow 68 := by decide +kernel
theorem inv_69 : InverseRow 69 := by decide +kernel
theorem inv_70 : InverseRow 70 := by decide +kernel
theorem inv_71 : InverseRow 71 := by decide +kernel
theorem inv_72 : InverseRow 72 := by decide +kernel
theorem inv_73 : InverseRow 73 := by decide +kernel
theorem support_9 : Support 9 := by decide +kernel

theorem facts_8 : ∀ i : Fin 16, Facts (index 8 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_8 : ∀ i : Fin 16, Alignment (index 8 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_8 : RawTest 8 := by decide +kernel
theorem hash_8 : HashTest 8 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
