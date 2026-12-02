import Levine.FiveHatThirdJointBlocks.Group03

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_0_12 : LocalRow 0 12 := by decide +kernel
theorem local_0_13 : LocalRow 0 13 := by decide +kernel
theorem local_0_14 : LocalRow 0 14 := by decide +kernel
theorem local_1_0 : LocalRow 1 0 := by decide +kernel
theorem inv_33 : InverseRow 33 := by decide +kernel
theorem inv_34 : InverseRow 34 := by decide +kernel
theorem inv_35 : InverseRow 35 := by decide +kernel
theorem inv_36 : InverseRow 36 := by decide +kernel
theorem inv_37 : InverseRow 37 := by decide +kernel
theorem inv_38 : InverseRow 38 := by decide +kernel
theorem inv_39 : InverseRow 39 := by decide +kernel
theorem inv_40 : InverseRow 40 := by decide +kernel
theorem support_4 : Support 4 := by decide +kernel
theorem support_5 : Support 5 := by decide +kernel

theorem facts_4 : ∀ i : Fin 16, Facts (index 4 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_4 : ∀ i : Fin 16, Alignment (index 4 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_4 : RankTest 4 := by decide +kernel
theorem raw_4 : RawTest 4 := by decide +kernel
theorem hash_4 : HashTest 4 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
