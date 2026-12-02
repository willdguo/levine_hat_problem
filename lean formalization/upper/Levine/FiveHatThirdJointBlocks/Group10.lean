import Levine.FiveHatThirdJointBlocks.Group09

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_2_2 : LocalRow 2 2 := by decide +kernel
theorem local_2_3 : LocalRow 2 3 := by decide +kernel
theorem local_2_4 : LocalRow 2 4 := by decide +kernel
theorem inv_82 : InverseRow 82 := by decide +kernel
theorem inv_83 : InverseRow 83 := by decide +kernel
theorem inv_84 : InverseRow 84 := by decide +kernel
theorem inv_85 : InverseRow 85 := by decide +kernel
theorem inv_86 : InverseRow 86 := by decide +kernel
theorem inv_87 : InverseRow 87 := by decide +kernel
theorem inv_88 : InverseRow 88 := by decide +kernel
theorem inv_89 : InverseRow 89 := by decide +kernel
theorem inv_90 : InverseRow 90 := by decide +kernel
theorem support_12 : Support 12 := by decide +kernel

theorem facts_10 : ∀ i : Fin 16, Facts (index 10 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_10 : ∀ i : Fin 16, Alignment (index 10 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_10 : RawTest 10 := by decide +kernel
theorem hash_10 : HashTest 10 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
