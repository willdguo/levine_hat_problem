import Levine.RankThreeLowCharts.Chart103SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart103SharedShards.Moves014
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0103

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 103 0 = 34122 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 103 = 34349 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 34122 ≤ a) (hi : a < 34349) :
    CheckedAddress a := by
  by_cases h7 : a < 34234
  · by_cases h3 : a < 34170
    · by_cases h1 : a < 34138
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 34154
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 34202
      · by_cases h4 : a < 34186
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 34218
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h11 : a < 34298
    · by_cases h9 : a < 34266
      · by_cases h8 : a < 34250
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 34282
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
    · by_cases h13 : a < 34330
      · by_cases h12 : a < 34314
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 34346
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 103 id < 116067)
    (h : address 103 id < RankThreeLowData.upper 103) :
    CheckedAddress (address 103 id) := by
  have eq : address 103 id = address 103 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked103Local : Checked (Archive.basis 3 103) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row103.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 103 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal103
    (row103.sound (by decide) tags103 terminal103 replay103) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index103.hits (RankThreeLowData.stars 103) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index103.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 103 localChecks id ordered f high


#print axioms checked103Local

end Levine.RankThreeLowCharts.Chart103
