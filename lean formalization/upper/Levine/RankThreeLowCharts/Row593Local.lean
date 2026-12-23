import Levine.RankThreeLowCharts.Chart593SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart593SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0593

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 593 0 = 86173 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 593 = 86226 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 86173 ≤ a) (hi : a < 86226) :
    CheckedAddress a := by
  by_cases h3 : a < 86197
  · by_cases h1 : a < 86181
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 86189
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 86213
    · by_cases h4 : a < 86205
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 86221
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 593 id < 116067)
    (h : address 593 id < RankThreeLowData.upper 593) :
    CheckedAddress (address 593 id) := by
  have eq : address 593 id = address 593 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked593Local : Checked (Archive.basis 3 593) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row593.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 593 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal593
    (row593.sound (by decide) tags593 terminal593 replay593) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index593.hits (RankThreeLowData.stars 593) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index593.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 593 localChecks id ordered f high


#print axioms checked593Local

end Levine.RankThreeLowCharts.Chart593
