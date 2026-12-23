import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1405SharedShards.Moves007
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1405

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1405 0 = 114115 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1405 = 114172 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 114115 ≤ a) (hi : a < 114172) :
    CheckedAddress a := by
  by_cases h4 : a < 114147
  · by_cases h2 : a < 114131
    · by_cases h1 : a < 114123
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 114139
      · exact moves2 _ (by omega) (by omega)
      · exact moves3 _ (by omega) (by omega)
  · by_cases h6 : a < 114163
    · by_cases h5 : a < 114155
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)
    · by_cases h7 : a < 114171
      · exact moves6 _ (by omega) (by omega)
      · exact moves7 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1405 id < 116067)
    (h : address 1405 id < RankThreeLowData.upper 1405) :
    CheckedAddress (address 1405 id) := by
  have eq : address 1405 id = address 1405 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1405Local : Checked (Archive.basis 3 1405) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1405.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1405 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1405
    (row1405.sound (by decide) tags1405 terminal1405 replay1405) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1405.hits (RankThreeLowData.stars 1405) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1405.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1405 localChecks id ordered f high


#print axioms checked1405Local

end Levine.RankThreeLowCharts.Chart1405
