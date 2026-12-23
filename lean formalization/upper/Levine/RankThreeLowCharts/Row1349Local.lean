import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1349SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1349

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1349 0 = 113850 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1349 = 113892 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 113850 ≤ a) (hi : a < 113892) :
    CheckedAddress a := by
  by_cases h3 : a < 113874
  · by_cases h1 : a < 113858
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 113866
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 113882
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 113890
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1349 id < 116067)
    (h : address 1349 id < RankThreeLowData.upper 1349) :
    CheckedAddress (address 1349 id) := by
  have eq : address 1349 id = address 1349 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1349Local : Checked (Archive.basis 3 1349) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1349.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1349 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1349
    (row1349.sound (by decide) tags1349 terminal1349 replay1349) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1349.hits (RankThreeLowData.stars 1349) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1349.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1349 localChecks id ordered f high


#print axioms checked1349Local

end Levine.RankThreeLowCharts.Chart1349
