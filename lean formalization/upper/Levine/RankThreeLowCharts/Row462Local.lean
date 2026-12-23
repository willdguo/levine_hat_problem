import Levine.RankThreeLowCharts.Chart462SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart462SharedShards.Moves015
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0462

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 462 0 = 74171 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 462 = 74293 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 74171 ≤ a) (hi : a < 74293) :
    CheckedAddress a := by
  by_cases h8 : a < 74235
  · by_cases h4 : a < 74203
    · by_cases h2 : a < 74187
      · by_cases h1 : a < 74179
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 74195
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 74219
      · by_cases h5 : a < 74211
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 74227
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
  · by_cases h12 : a < 74267
    · by_cases h10 : a < 74251
      · by_cases h9 : a < 74243
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 74259
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
    · by_cases h14 : a < 74283
      · by_cases h13 : a < 74275
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 74291
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 462 id < 116067)
    (h : address 462 id < RankThreeLowData.upper 462) :
    CheckedAddress (address 462 id) := by
  have eq : address 462 id = address 462 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked462Local : Checked (Archive.basis 3 462) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row462.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 462 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal462
    (row462.sound (by decide) tags462 terminal462 replay462) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index462.hits (RankThreeLowData.stars 462) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index462.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 462 localChecks id ordered f high


#print axioms checked462Local

end Levine.RankThreeLowCharts.Chart462
