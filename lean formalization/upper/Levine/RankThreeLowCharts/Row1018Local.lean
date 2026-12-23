import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1018SharedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1018

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1018 0 = 104096 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1018 = 104296 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 104096 ≤ a) (hi : a < 104296) :
    CheckedAddress a := by
  by_cases h6 : a < 104192
  · by_cases h3 : a < 104144
    · by_cases h1 : a < 104112
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 104128
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 104160
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 104176
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 104240
    · by_cases h7 : a < 104208
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 104224
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h11 : a < 104272
      · by_cases h10 : a < 104256
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 104288
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1018 id < 116067)
    (h : address 1018 id < RankThreeLowData.upper 1018) :
    CheckedAddress (address 1018 id) := by
  have eq : address 1018 id = address 1018 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1018Local : Checked (Archive.basis 3 1018) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1018.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1018 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1018
    (row1018.sound (by decide) tags1018 terminal1018 replay1018) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1018.hits (RankThreeLowData.stars 1018) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1018.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1018 localChecks id ordered f high


#print axioms checked1018Local

end Levine.RankThreeLowCharts.Chart1018
