import Levine.RankThreeLowCharts.Chart71SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart71SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0071

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 71 0 = 27451 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 71 = 27504 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 27451 ≤ a) (hi : a < 27504) :
    CheckedAddress a := by
  by_cases h3 : a < 27475
  · by_cases h1 : a < 27459
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 27467
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 27491
    · by_cases h4 : a < 27483
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 27499
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 71 id < 116067)
    (h : address 71 id < RankThreeLowData.upper 71) :
    CheckedAddress (address 71 id) := by
  have eq : address 71 id = address 71 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked71Local : Checked (Archive.basis 3 71) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row71.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 71 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal71
    (row71.sound (by decide) tags71 terminal71 replay71) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index71.hits (RankThreeLowData.stars 71) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index71.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 71 localChecks id ordered f high


#print axioms checked71Local

end Levine.RankThreeLowCharts.Chart71
