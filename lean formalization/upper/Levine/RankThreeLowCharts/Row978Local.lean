import Levine.RankThreeLowCharts.Chart978SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart978SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0978

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 978 0 = 102494 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 978 = 102568 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 102494 ≤ a) (hi : a < 102568) :
    CheckedAddress a := by
  by_cases h5 : a < 102534
  · by_cases h2 : a < 102510
    · by_cases h1 : a < 102502
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 102518
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 102526
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 102550
    · by_cases h6 : a < 102542
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 102558
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 102566
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 978 id < 116067)
    (h : address 978 id < RankThreeLowData.upper 978) :
    CheckedAddress (address 978 id) := by
  have eq : address 978 id = address 978 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked978Local : Checked (Archive.basis 3 978) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row978.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 978 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal978
    (row978.sound (by decide) tags978 terminal978 replay978) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index978.hits (RankThreeLowData.stars 978) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index978.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 978 localChecks id ordered f high


#print axioms checked978Local

end Levine.RankThreeLowCharts.Chart978
