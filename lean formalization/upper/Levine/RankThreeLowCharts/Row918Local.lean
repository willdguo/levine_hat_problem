import Levine.RankThreeLowCharts.Chart918SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart918SharedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0918

namespace Levine.RankThreeLowCharts.Chart918
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 918 0 = 101458 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 918 = 101543 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 101458 ≤ a) (hi : a < 101543) :
    CheckedAddress a := by
  by_cases h5 : a < 101498
  · by_cases h2 : a < 101474
    · by_cases h1 : a < 101466
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 101482
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 101490
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h8 : a < 101522
    · by_cases h6 : a < 101506
      · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 101514
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
    · by_cases h9 : a < 101530
      · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 101538
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 918 id < 116067)
    (h : address 918 id < RankThreeLowData.upper 918) :
    CheckedAddress (address 918 id) := by
  have eq : address 918 id = address 918 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked918Local : Checked (Archive.basis 3 918) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row918.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 918 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal918
    (row918.sound (by decide) tags918 terminal918 replay918) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index918.hits (RankThreeLowData.stars 918) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index918.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 918 localChecks id ordered f high


#print axioms checked918Local

end Levine.RankThreeLowCharts.Chart918
