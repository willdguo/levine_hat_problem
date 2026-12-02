import Levine.FiveHatThirdJointBlocks.Group06

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_1_7 : LocalRow 1 7 := by decide +kernel
theorem local_1_8 : LocalRow 1 8 := by decide +kernel
theorem local_1_9 : LocalRow 1 9 := by decide +kernel
theorem inv_58 : InverseRow 58 := by decide +kernel
theorem inv_59 : InverseRow 59 := by decide +kernel
theorem inv_60 : InverseRow 60 := by decide +kernel
theorem inv_61 : InverseRow 61 := by decide +kernel
theorem inv_62 : InverseRow 62 := by decide +kernel
theorem inv_63 : InverseRow 63 := by decide +kernel
theorem inv_64 : InverseRow 64 := by decide +kernel
theorem inv_65 : InverseRow 65 := by decide +kernel
theorem support_8 : Support 8 := by decide +kernel

theorem facts_7 : ∀ i : Fin 16, Facts (index 7 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_7 : ∀ i : Fin 16, Alignment (index 7 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_7 : RawTest 7 := by decide +kernel
theorem hash_7 : HashTest 7 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
