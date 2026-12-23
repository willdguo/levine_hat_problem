import Levine.RankThreeLowCharts.Chart170SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart170SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0170

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 170 0 = 40609 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 170 = 40683 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 40609 ≤ a) (hi : a < 40683) :
    CheckedAddress a := by
  by_cases h5 : a < 40649
  · by_cases h2 : a < 40625
    · by_cases h1 : a < 40617
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 40633
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 40641
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 40665
    · by_cases h6 : a < 40657
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 40673
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 40681
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 170 id < 116067)
    (h : address 170 id < RankThreeLowData.upper 170) :
    CheckedAddress (address 170 id) := by
  have eq : address 170 id = address 170 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked170Local : Checked (Archive.basis 3 170) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row170.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 170 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal170
    (row170.sound (by decide) tags170 terminal170 replay170) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index170.hits (RankThreeLowData.stars 170) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index170.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 170 localChecks id ordered f high


#print axioms checked170Local

end Levine.RankThreeLowCharts.Chart170
