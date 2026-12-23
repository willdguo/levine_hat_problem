import Levine.RankThreeLowCharts.Chart429SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart429SharedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0429

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 429 0 = 68667 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 429 = 68833 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 68667 ≤ a) (hi : a < 68833) :
    CheckedAddress a := by
  by_cases h5 : a < 68747
  · by_cases h2 : a < 68699
    · by_cases h1 : a < 68683
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 68715
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 68731
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h8 : a < 68795
    · by_cases h6 : a < 68763
      · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 68779
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
    · by_cases h9 : a < 68811
      · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 68827
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 429 id < 116067)
    (h : address 429 id < RankThreeLowData.upper 429) :
    CheckedAddress (address 429 id) := by
  have eq : address 429 id = address 429 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked429Local : Checked (Archive.basis 3 429) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row429.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 429 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal429
    (row429.sound (by decide) tags429 terminal429 replay429) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index429.hits (RankThreeLowData.stars 429) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index429.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 429 localChecks id ordered f high


#print axioms checked429Local

end Levine.RankThreeLowCharts.Chart429
