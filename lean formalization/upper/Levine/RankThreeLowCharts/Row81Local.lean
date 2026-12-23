import Levine.RankThreeLowCharts.Chart81SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart81SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0081

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 81 0 = 29496 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 81 = 29549 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 29496 ≤ a) (hi : a < 29549) :
    CheckedAddress a := by
  by_cases h3 : a < 29520
  · by_cases h1 : a < 29504
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 29512
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 29536
    · by_cases h4 : a < 29528
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 29544
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 81 id < 116067)
    (h : address 81 id < RankThreeLowData.upper 81) :
    CheckedAddress (address 81 id) := by
  have eq : address 81 id = address 81 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked81Local : Checked (Archive.basis 3 81) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row81.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 81 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal81
    (row81.sound (by decide) tags81 terminal81 replay81) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index81.hits (RankThreeLowData.stars 81) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index81.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 81 localChecks id ordered f high


#print axioms checked81Local

end Levine.RankThreeLowCharts.Chart81
