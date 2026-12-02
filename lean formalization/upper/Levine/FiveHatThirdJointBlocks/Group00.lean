import Levine.FiveHatThirdJointTables
import Levine.FiveHatThirdRoster

namespace Levine.FiveHats.Third.Mixed.Checked

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem local_0_0 : LocalRow 0 0 := by decide +kernel
theorem local_0_1 : LocalRow 0 1 := by decide +kernel
theorem local_0_2 : LocalRow 0 2 := by decide +kernel
theorem inv_0 : InverseRow 0 := by decide +kernel
theorem inv_1 : InverseRow 1 := by decide +kernel
theorem inv_2 : InverseRow 2 := by decide +kernel
theorem inv_3 : InverseRow 3 := by decide +kernel
theorem inv_4 : InverseRow 4 := by decide +kernel
theorem inv_5 : InverseRow 5 := by decide +kernel
theorem inv_6 : InverseRow 6 := by decide +kernel
theorem inv_7 : InverseRow 7 := by decide +kernel
theorem support_0 : Support 0 := by decide +kernel

theorem facts_0 : ∀ i : Fin 16, Facts (index 0 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem align_0 : ∀ i : Fin 16, Alignment (index 0 i) := by
  intro i
  fin_cases i <;> decide +kernel

end Levine.FiveHats.Third.Mixed.Checked

namespace Levine.FiveHats.Third.Mixed.Roster

set_option Elab.async false
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem ranks_0 : RankTest 0 := by decide +kernel
theorem raw_0 : RawTest 0 := by decide +kernel
theorem hash_0 : HashTest 0 := by decide +kernel
theorem candidates_0 : CandidateTest 0 := by decide +kernel
theorem positions_0 : PositionTest 0 := by decide +kernel
theorem directions_0 : DirectionTest 0 := by decide +kernel

end Levine.FiveHats.Third.Mixed.Roster
