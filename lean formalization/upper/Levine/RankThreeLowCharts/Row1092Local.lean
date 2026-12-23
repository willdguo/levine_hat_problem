import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1092SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1092

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1092 0 = 108997 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1092 = 109087 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 108997 ≤ a) (hi : a < 109087) :
    CheckedAddress a := by
  by_cases h6 : a < 109045
  · by_cases h3 : a < 109021
    · by_cases h1 : a < 109005
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 109013
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 109029
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 109037
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 109069
    · by_cases h7 : a < 109053
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 109061
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 109077
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 109085
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1092 id < 116067)
    (h : address 1092 id < RankThreeLowData.upper 1092) :
    CheckedAddress (address 1092 id) := by
  have eq : address 1092 id = address 1092 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1092Local : Checked (Archive.basis 3 1092) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1092.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1092 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1092
    (row1092.sound (by decide) tags1092 terminal1092 replay1092) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1092.hits (RankThreeLowData.stars 1092) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1092.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1092 localChecks id ordered f high


#print axioms checked1092Local

end Levine.RankThreeLowCharts.Chart1092
