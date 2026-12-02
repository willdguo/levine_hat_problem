import Levine.FiveHatThirdJointBlocks.Group10

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_2_5 : LocalRow 2 5 := by decide +kernel
theorem local_2_6 : LocalRow 2 6 := by decide +kernel
theorem local_2_7 : LocalRow 2 7 := by decide +kernel
theorem inv_91 : InverseRow 91 := by decide +kernel
theorem inv_92 : InverseRow 92 := by decide +kernel
theorem inv_93 : InverseRow 93 := by decide +kernel
theorem inv_94 : InverseRow 94 := by decide +kernel
theorem inv_95 : InverseRow 95 := by decide +kernel
theorem inv_96 : InverseRow 96 := by decide +kernel
theorem inv_97 : InverseRow 97 := by decide +kernel
theorem inv_98 : InverseRow 98 := by decide +kernel
theorem support_13 : Support 13 := by decide +kernel

theorem facts_11 : ∀ i : Fin 16, Facts (index 11 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_11 : ∀ i : Fin 16, Alignment (index 11 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem raw_11 : RawTest 11 := by decide +kernel
theorem hash_11 : HashTest 11 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
