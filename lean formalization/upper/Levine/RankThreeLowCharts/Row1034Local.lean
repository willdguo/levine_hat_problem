import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1034SharedShards.Moves014
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1034

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1034 0 = 105447 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1034 = 105567 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 105447 ≤ a) (hi : a < 105567) :
    CheckedAddress a := by
  by_cases h7 : a < 105503
  · by_cases h3 : a < 105471
    · by_cases h1 : a < 105455
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 105463
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 105487
      · by_cases h4 : a < 105479
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 105495
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h11 : a < 105535
    · by_cases h9 : a < 105519
      · by_cases h8 : a < 105511
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 105527
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
    · by_cases h13 : a < 105551
      · by_cases h12 : a < 105543
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 105559
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1034 id < 116067)
    (h : address 1034 id < RankThreeLowData.upper 1034) :
    CheckedAddress (address 1034 id) := by
  have eq : address 1034 id = address 1034 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1034Local : Checked (Archive.basis 3 1034) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1034.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1034 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1034
    (row1034.sound (by decide) tags1034 terminal1034 replay1034) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1034.hits (RankThreeLowData.stars 1034) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1034.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1034 localChecks id ordered f high


#print axioms checked1034Local

end Levine.RankThreeLowCharts.Chart1034
