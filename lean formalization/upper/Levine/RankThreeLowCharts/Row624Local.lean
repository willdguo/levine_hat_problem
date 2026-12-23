import Levine.RankThreeLowCharts.Chart624SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart624SharedShards.Moves015
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0624

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 624 0 = 86977 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 624 = 87221 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 86977 ≤ a) (hi : a < 87221) :
    CheckedAddress a := by
  by_cases h8 : a < 87105
  · by_cases h4 : a < 87041
    · by_cases h2 : a < 87009
      · by_cases h1 : a < 86993
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 87025
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 87073
      · by_cases h5 : a < 87057
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 87089
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
  · by_cases h12 : a < 87169
    · by_cases h10 : a < 87137
      · by_cases h9 : a < 87121
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 87153
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
    · by_cases h14 : a < 87201
      · by_cases h13 : a < 87185
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 87217
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 624 id < 116067)
    (h : address 624 id < RankThreeLowData.upper 624) :
    CheckedAddress (address 624 id) := by
  have eq : address 624 id = address 624 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked624Local : Checked (Archive.basis 3 624) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row624.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 624 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal624
    (row624.sound (by decide) tags624 terminal624 replay624) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index624.hits (RankThreeLowData.stars 624) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index624.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 624 localChecks id ordered f high


#print axioms checked624Local

end Levine.RankThreeLowCharts.Chart624
