import Levine.RankThreeLowCharts.Chart73SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart73SharedShards.Moves013
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0073

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 73 0 = 27543 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 73 = 27755 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 27543 ≤ a) (hi : a < 27755) :
    CheckedAddress a := by
  by_cases h7 : a < 27655
  · by_cases h3 : a < 27591
    · by_cases h1 : a < 27559
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 27575
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 27623
      · by_cases h4 : a < 27607
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 27639
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h10 : a < 27703
    · by_cases h8 : a < 27671
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 27687
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
    · by_cases h12 : a < 27735
      · by_cases h11 : a < 27719
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 27751
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 73 id < 116067)
    (h : address 73 id < RankThreeLowData.upper 73) :
    CheckedAddress (address 73 id) := by
  have eq : address 73 id = address 73 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked73Local : Checked (Archive.basis 3 73) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row73.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 73 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal73
    (row73.sound (by decide) tags73 terminal73 replay73) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index73.hits (RankThreeLowData.stars 73) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index73.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 73 localChecks id ordered f high


#print axioms checked73Local

end Levine.RankThreeLowCharts.Chart73
