import Levine.RankThreeLowCharts.Chart588SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart588SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart588SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart588SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart588SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart588SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0588

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 588 0 = 86033 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 588 = 86078 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 86033 ≤ a) (hi : a < 86078) :
    CheckedAddress a := by
  by_cases h3 : a < 86057
  · by_cases h1 : a < 86041
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 86049
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 86065
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 86073
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 588 id < 116067)
    (h : address 588 id < RankThreeLowData.upper 588) :
    CheckedAddress (address 588 id) := by
  have eq : address 588 id = address 588 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked588Local : Checked (Archive.basis 3 588) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row588.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 588 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal588
    (row588.sound (by decide) tags588 terminal588 replay588) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index588.hits (RankThreeLowData.stars 588) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index588.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 588 localChecks id ordered f high


#print axioms checked588Local

end Levine.RankThreeLowCharts.Chart588
