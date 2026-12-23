import Levine.RankThreeLowCharts.Chart561SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart561SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0561

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 561 0 = 84146 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 561 = 84197 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 84146 ≤ a) (hi : a < 84197) :
    CheckedAddress a := by
  by_cases h3 : a < 84170
  · by_cases h1 : a < 84154
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 84162
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 84186
    · by_cases h4 : a < 84178
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 84194
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 561 id < 116067)
    (h : address 561 id < RankThreeLowData.upper 561) :
    CheckedAddress (address 561 id) := by
  have eq : address 561 id = address 561 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked561Local : Checked (Archive.basis 3 561) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row561.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 561 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal561
    (row561.sound (by decide) tags561 terminal561 replay561) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index561.hits (RankThreeLowData.stars 561) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index561.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 561 localChecks id ordered f high


#print axioms checked561Local

end Levine.RankThreeLowCharts.Chart561
