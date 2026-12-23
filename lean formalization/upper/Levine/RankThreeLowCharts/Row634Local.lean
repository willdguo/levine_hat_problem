import Levine.RankThreeLowCharts.Chart634SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart634SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart634SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart634SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart634SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart634SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0634

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 634 0 = 88591 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 634 = 88637 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 88591 ≤ a) (hi : a < 88637) :
    CheckedAddress a := by
  by_cases h3 : a < 88615
  · by_cases h1 : a < 88599
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 88607
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 88623
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 88631
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 634 id < 116067)
    (h : address 634 id < RankThreeLowData.upper 634) :
    CheckedAddress (address 634 id) := by
  have eq : address 634 id = address 634 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked634Local : Checked (Archive.basis 3 634) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row634.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 634 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal634
    (row634.sound (by decide) tags634 terminal634 replay634) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index634.hits (RankThreeLowData.stars 634) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index634.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 634 localChecks id ordered f high


#print axioms checked634Local

end Levine.RankThreeLowCharts.Chart634
