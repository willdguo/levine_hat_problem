import Levine.FiveHatThirdJointBlocks.Group11

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_2_8 : LocalRow 2 8 := by decide +kernel
theorem local_2_9 : LocalRow 2 9 := by decide +kernel
theorem local_2_10 : LocalRow 2 10 := by decide +kernel
theorem inv_99 : InverseRow 99 := by decide +kernel
theorem inv_100 : InverseRow 100 := by decide +kernel
theorem inv_101 : InverseRow 101 := by decide +kernel
theorem inv_102 : InverseRow 102 := by decide +kernel
theorem inv_103 : InverseRow 103 := by decide +kernel
theorem inv_104 : InverseRow 104 := by decide +kernel
theorem inv_105 : InverseRow 105 := by decide +kernel
theorem inv_106 : InverseRow 106 := by decide +kernel
theorem support_14 : Support 14 := by decide +kernel

theorem facts_12 : ∀ i : Fin 16, Facts (index 12 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_12 : ∀ i : Fin 16, Alignment (index 12 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_12 : RawTest 12 := by decide +kernel
theorem hash_12 : HashTest 12 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
