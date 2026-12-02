import Levine.FiveHatThirdJointBlocks.Group02

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_0_9 : LocalRow 0 9 := by decide +kernel
theorem local_0_10 : LocalRow 0 10 := by decide +kernel
theorem local_0_11 : LocalRow 0 11 := by decide +kernel
theorem inv_24 : InverseRow 24 := by decide +kernel
theorem inv_25 : InverseRow 25 := by decide +kernel
theorem inv_26 : InverseRow 26 := by decide +kernel
theorem inv_27 : InverseRow 27 := by decide +kernel
theorem inv_28 : InverseRow 28 := by decide +kernel
theorem inv_29 : InverseRow 29 := by decide +kernel
theorem inv_30 : InverseRow 30 := by decide +kernel
theorem inv_31 : InverseRow 31 := by decide +kernel
theorem inv_32 : InverseRow 32 := by decide +kernel
theorem support_3 : Support 3 := by decide +kernel

theorem facts_3 : ∀ i : Fin 16, Facts (index 3 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_3 : ∀ i : Fin 16, Alignment (index 3 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_3 : RankTest 3 := by decide +kernel
theorem raw_3 : RawTest 3 := by decide +kernel
theorem hash_3 : HashTest 3 := by decide +kernel
theorem candidates_3 : CandidateTest 3 := by decide +kernel
theorem positions_3 : PositionTest 3 := by decide +kernel
theorem directions_3 : DirectionTest 3 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
