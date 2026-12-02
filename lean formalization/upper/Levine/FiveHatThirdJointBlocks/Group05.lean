import Levine.FiveHatThirdJointBlocks.Group04

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_1_1 : LocalRow 1 1 := by decide +kernel
theorem local_1_2 : LocalRow 1 2 := by decide +kernel
theorem local_1_3 : LocalRow 1 3 := by decide +kernel
theorem inv_41 : InverseRow 41 := by decide +kernel
theorem inv_42 : InverseRow 42 := by decide +kernel
theorem inv_43 : InverseRow 43 := by decide +kernel
theorem inv_44 : InverseRow 44 := by decide +kernel
theorem inv_45 : InverseRow 45 := by decide +kernel
theorem inv_46 : InverseRow 46 := by decide +kernel
theorem inv_47 : InverseRow 47 := by decide +kernel
theorem inv_48 : InverseRow 48 := by decide +kernel
theorem support_6 : Support 6 := by decide +kernel

theorem facts_5 : ∀ i : Fin 16, Facts (index 5 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_5 : ∀ i : Fin 16, Alignment (index 5 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_5 : RankTest 5 := by decide +kernel
theorem raw_5 : RawTest 5 := by decide +kernel
theorem hash_5 : HashTest 5 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
