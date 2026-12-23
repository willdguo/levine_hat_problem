import Levine.RankThreeLowCharts.Chart613SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart613SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0613

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 613 0 = 86386 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 613 = 86463 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 86386 ≤ a) (hi : a < 86463) :
    CheckedAddress a := by
  by_cases h5 : a < 86426
  · by_cases h2 : a < 86402
    · by_cases h1 : a < 86394
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 86410
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 86418
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 86442
    · by_cases h6 : a < 86434
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 86450
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 86458
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 613 id < 116067)
    (h : address 613 id < RankThreeLowData.upper 613) :
    CheckedAddress (address 613 id) := by
  have eq : address 613 id = address 613 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked613Local : Checked (Archive.basis 3 613) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row613.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 613 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal613
    (row613.sound (by decide) tags613 terminal613 replay613) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index613.hits (RankThreeLowData.stars 613) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index613.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 613 localChecks id ordered f high


#print axioms checked613Local

end Levine.RankThreeLowCharts.Chart613
