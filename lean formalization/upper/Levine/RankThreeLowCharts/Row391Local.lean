import Levine.RankThreeLowCharts.Chart391SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart391SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart391SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart391SharedShards.Moves003
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0391

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 391 0 = 66299 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 391 = 66360 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 66299 ≤ a) (hi : a < 66360) :
    CheckedAddress a := by
  by_cases h2 : a < 66331
  · by_cases h1 : a < 66315
    · exact moves0 _ (by omega) (by omega)
    · exact moves1 _ (by omega) (by omega)
  · by_cases h3 : a < 66347
    · exact moves2 _ (by omega) (by omega)
    · exact moves3 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 391 id < 116067)
    (h : address 391 id < RankThreeLowData.upper 391) :
    CheckedAddress (address 391 id) := by
  have eq : address 391 id = address 391 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked391Local : Checked (Archive.basis 3 391) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row391.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 391 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal391
    (row391.sound (by decide) tags391 terminal391 replay391) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index391.hits (RankThreeLowData.stars 391) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index391.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 391 localChecks id ordered f high


#print axioms checked391Local

end Levine.RankThreeLowCharts.Chart391
