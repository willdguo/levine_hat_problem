import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1027SharedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1027

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1027 0 = 104770 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1027 = 104839 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 104770 ≤ a) (hi : a < 104839) :
    CheckedAddress a := by
  by_cases h4 : a < 104802
  · by_cases h2 : a < 104786
    · by_cases h1 : a < 104778
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 104794
      · exact moves2 _ (by omega) (by omega)
      · exact moves3 _ (by omega) (by omega)
  · by_cases h6 : a < 104818
    · by_cases h5 : a < 104810
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)
    · by_cases h7 : a < 104826
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 104834
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1027 id < 116067)
    (h : address 1027 id < RankThreeLowData.upper 1027) :
    CheckedAddress (address 1027 id) := by
  have eq : address 1027 id = address 1027 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1027Local : Checked (Archive.basis 3 1027) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1027.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1027 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1027
    (row1027.sound (by decide) tags1027 terminal1027 replay1027) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1027.hits (RankThreeLowData.stars 1027) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1027.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1027 localChecks id ordered f high


#print axioms checked1027Local

end Levine.RankThreeLowCharts.Chart1027
