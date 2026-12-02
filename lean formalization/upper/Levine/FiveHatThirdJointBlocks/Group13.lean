import Levine.FiveHatThirdJointBlocks.Group12

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_2_11 : LocalRow 2 11 := by decide +kernel
theorem local_2_12 : LocalRow 2 12 := by decide +kernel
theorem local_2_13 : LocalRow 2 13 := by decide +kernel
theorem local_2_14 : LocalRow 2 14 := by decide +kernel
theorem inv_107 : InverseRow 107 := by decide +kernel
theorem inv_108 : InverseRow 108 := by decide +kernel
theorem inv_109 : InverseRow 109 := by decide +kernel
theorem inv_110 : InverseRow 110 := by decide +kernel
theorem inv_111 : InverseRow 111 := by decide +kernel
theorem inv_112 : InverseRow 112 := by decide +kernel
theorem inv_113 : InverseRow 113 := by decide +kernel
theorem inv_114 : InverseRow 114 := by decide +kernel
theorem inv_115 : InverseRow 115 := by decide +kernel
theorem support_15 : Support 15 := by decide +kernel
theorem support_16 : Support 16 := by decide +kernel

theorem facts_13 : ∀ i : Fin 16, Facts (index 13 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_13 : ∀ i : Fin 16, Alignment (index 13 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_13 : RawTest 13 := by decide +kernel
theorem hash_13 : HashTest 13 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
