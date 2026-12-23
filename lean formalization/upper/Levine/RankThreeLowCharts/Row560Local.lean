import Levine.RankThreeLowCharts.Chart560SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart560SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart560SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart560SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart560SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart560SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0560

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 560 0 = 84059 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 560 = 84146 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 84059 ≤ a) (hi : a < 84146) :
    CheckedAddress a := by
  by_cases h3 : a < 84107
  · by_cases h1 : a < 84075
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 84091
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 84123
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 84139
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 560 id < 116067)
    (h : address 560 id < RankThreeLowData.upper 560) :
    CheckedAddress (address 560 id) := by
  have eq : address 560 id = address 560 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked560Local : Checked (Archive.basis 3 560) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row560.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 560 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal560
    (row560.sound (by decide) tags560 terminal560 replay560) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index560.hits (RankThreeLowData.stars 560) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index560.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 560 localChecks id ordered f high


#print axioms checked560Local

end Levine.RankThreeLowCharts.Chart560
