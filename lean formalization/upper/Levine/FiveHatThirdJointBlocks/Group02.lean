import Levine.FiveHatThirdJointBlocks.Group01

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_0_6 : LocalRow 0 6 := by decide +kernel
theorem local_0_7 : LocalRow 0 7 := by decide +kernel
theorem local_0_8 : LocalRow 0 8 := by decide +kernel
theorem inv_16 : InverseRow 16 := by decide +kernel
theorem inv_17 : InverseRow 17 := by decide +kernel
theorem inv_18 : InverseRow 18 := by decide +kernel
theorem inv_19 : InverseRow 19 := by decide +kernel
theorem inv_20 : InverseRow 20 := by decide +kernel
theorem inv_21 : InverseRow 21 := by decide +kernel
theorem inv_22 : InverseRow 22 := by decide +kernel
theorem inv_23 : InverseRow 23 := by decide +kernel
theorem support_2 : Support 2 := by decide +kernel

theorem facts_2 : ∀ i : Fin 16, Facts (index 2 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_2 : ∀ i : Fin 16, Alignment (index 2 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_2 : RankTest 2 := by decide +kernel
theorem raw_2 : RawTest 2 := by decide +kernel
theorem hash_2 : HashTest 2 := by decide +kernel
theorem candidates_2 : CandidateTest 2 := by decide +kernel
theorem positions_2 : PositionTest 2 := by decide +kernel
theorem directions_2 : DirectionTest 2 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
