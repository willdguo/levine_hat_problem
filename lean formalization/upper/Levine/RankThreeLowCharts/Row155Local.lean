import Levine.RankThreeLowCharts.Chart155SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart155SharedShards.Moves013
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0155

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 155 0 = 39575 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 155 = 39683 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 39575 ≤ a) (hi : a < 39683) :
    CheckedAddress a := by
  by_cases h7 : a < 39631
  · by_cases h3 : a < 39599
    · by_cases h1 : a < 39583
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 39591
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 39615
      · by_cases h4 : a < 39607
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 39623
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h10 : a < 39655
    · by_cases h8 : a < 39639
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 39647
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
    · by_cases h12 : a < 39671
      · by_cases h11 : a < 39663
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 39679
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 155 id < 116067)
    (h : address 155 id < RankThreeLowData.upper 155) :
    CheckedAddress (address 155 id) := by
  have eq : address 155 id = address 155 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked155Local : Checked (Archive.basis 3 155) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row155.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 155 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal155
    (row155.sound (by decide) tags155 terminal155 replay155) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index155.hits (RankThreeLowData.stars 155) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index155.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 155 localChecks id ordered f high


#print axioms checked155Local

end Levine.RankThreeLowCharts.Chart155
