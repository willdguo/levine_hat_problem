import Levine.RankThreeLowCharts.Chart894SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart894SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart894SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart894SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart894SharedShards.Moves004
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0894

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 894 0 = 100525 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 894 = 100591 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 100525 ≤ a) (hi : a < 100591) :
    CheckedAddress a := by
  by_cases h2 : a < 100557
  · by_cases h1 : a < 100541
    · exact moves0 _ (by omega) (by omega)
    · exact moves1 _ (by omega) (by omega)
  · by_cases h3 : a < 100573
    · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 100589
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 894 id < 116067)
    (h : address 894 id < RankThreeLowData.upper 894) :
    CheckedAddress (address 894 id) := by
  have eq : address 894 id = address 894 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked894Local : Checked (Archive.basis 3 894) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row894.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 894 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal894
    (row894.sound (by decide) tags894 terminal894 replay894) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index894.hits (RankThreeLowData.stars 894) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index894.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 894 localChecks id ordered f high


#print axioms checked894Local

end Levine.RankThreeLowCharts.Chart894
