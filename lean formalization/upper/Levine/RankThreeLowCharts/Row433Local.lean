import Levine.RankThreeLowCharts.Chart433SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart433SharedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0433

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 433 0 = 68942 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 433 = 69026 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 68942 ≤ a) (hi : a < 69026) :
    CheckedAddress a := by
  by_cases h5 : a < 68982
  · by_cases h2 : a < 68958
    · by_cases h1 : a < 68950
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 68966
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 68974
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h8 : a < 69006
    · by_cases h6 : a < 68990
      · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 68998
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
    · by_cases h9 : a < 69014
      · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 69022
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 433 id < 116067)
    (h : address 433 id < RankThreeLowData.upper 433) :
    CheckedAddress (address 433 id) := by
  have eq : address 433 id = address 433 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked433Local : Checked (Archive.basis 3 433) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row433.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 433 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal433
    (row433.sound (by decide) tags433 terminal433 replay433) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index433.hits (RankThreeLowData.stars 433) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index433.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 433 localChecks id ordered f high


#print axioms checked433Local

end Levine.RankThreeLowCharts.Chart433
