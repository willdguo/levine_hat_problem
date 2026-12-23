import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1150SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1150

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1150 0 = 109894 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1150 = 109943 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 109894 ≤ a) (hi : a < 109943) :
    CheckedAddress a := by
  by_cases h3 : a < 109918
  · by_cases h1 : a < 109902
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 109910
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 109934
    · by_cases h4 : a < 109926
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 109942
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1150 id < 116067)
    (h : address 1150 id < RankThreeLowData.upper 1150) :
    CheckedAddress (address 1150 id) := by
  have eq : address 1150 id = address 1150 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1150Local : Checked (Archive.basis 3 1150) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1150.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1150 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1150
    (row1150.sound (by decide) tags1150 terminal1150 replay1150) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1150.hits (RankThreeLowData.stars 1150) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1150.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1150 localChecks id ordered f high


#print axioms checked1150Local

end Levine.RankThreeLowCharts.Chart1150
