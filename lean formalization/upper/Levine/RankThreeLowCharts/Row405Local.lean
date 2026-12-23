import Levine.RankThreeLowCharts.Chart405SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart405SharedShards.Moves007
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0405

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 405 0 = 67178 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 405 = 67294 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 67178 ≤ a) (hi : a < 67294) :
    CheckedAddress a := by
  by_cases h4 : a < 67242
  · by_cases h2 : a < 67210
    · by_cases h1 : a < 67194
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 67226
      · exact moves2 _ (by omega) (by omega)
      · exact moves3 _ (by omega) (by omega)
  · by_cases h6 : a < 67274
    · by_cases h5 : a < 67258
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)
    · by_cases h7 : a < 67290
      · exact moves6 _ (by omega) (by omega)
      · exact moves7 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 405 id < 116067)
    (h : address 405 id < RankThreeLowData.upper 405) :
    CheckedAddress (address 405 id) := by
  have eq : address 405 id = address 405 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked405Local : Checked (Archive.basis 3 405) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row405.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 405 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal405
    (row405.sound (by decide) tags405 terminal405 replay405) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index405.hits (RankThreeLowData.stars 405) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index405.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 405 localChecks id ordered f high


#print axioms checked405Local

end Levine.RankThreeLowCharts.Chart405
