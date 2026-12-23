import Levine.RankThreeLowCharts.Chart255SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart255SharedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0255

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 255 0 = 51076 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 255 = 51274 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 51076 ≤ a) (hi : a < 51274) :
    CheckedAddress a := by
  by_cases h6 : a < 51172
  · by_cases h3 : a < 51124
    · by_cases h1 : a < 51092
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 51108
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 51140
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 51156
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 51220
    · by_cases h7 : a < 51188
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 51204
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h11 : a < 51252
      · by_cases h10 : a < 51236
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 51268
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 255 id < 116067)
    (h : address 255 id < RankThreeLowData.upper 255) :
    CheckedAddress (address 255 id) := by
  have eq : address 255 id = address 255 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked255Local : Checked (Archive.basis 3 255) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row255.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 255 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal255
    (row255.sound (by decide) tags255 terminal255 replay255) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index255.hits (RankThreeLowData.stars 255) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index255.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 255 localChecks id ordered f high


#print axioms checked255Local

end Levine.RankThreeLowCharts.Chart255
