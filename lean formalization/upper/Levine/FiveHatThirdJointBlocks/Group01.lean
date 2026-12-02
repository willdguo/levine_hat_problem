import Levine.FiveHatThirdJointBlocks.Group00

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_0_3 : LocalRow 0 3 := by decide +kernel
theorem local_0_4 : LocalRow 0 4 := by decide +kernel
theorem local_0_5 : LocalRow 0 5 := by decide +kernel
theorem inv_8 : InverseRow 8 := by decide +kernel
theorem inv_9 : InverseRow 9 := by decide +kernel
theorem inv_10 : InverseRow 10 := by decide +kernel
theorem inv_11 : InverseRow 11 := by decide +kernel
theorem inv_12 : InverseRow 12 := by decide +kernel
theorem inv_13 : InverseRow 13 := by decide +kernel
theorem inv_14 : InverseRow 14 := by decide +kernel
theorem inv_15 : InverseRow 15 := by decide +kernel
theorem support_1 : Support 1 := by decide +kernel

theorem facts_1 : ∀ i : Fin 16, Facts (index 1 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_1 : ∀ i : Fin 16, Alignment (index 1 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_1 : RankTest 1 := by decide +kernel
theorem raw_1 : RawTest 1 := by decide +kernel
theorem hash_1 : HashTest 1 := by decide +kernel
theorem candidates_1 : CandidateTest 1 := by decide +kernel
theorem positions_1 : PositionTest 1 := by decide +kernel
theorem directions_1 : DirectionTest 1 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
