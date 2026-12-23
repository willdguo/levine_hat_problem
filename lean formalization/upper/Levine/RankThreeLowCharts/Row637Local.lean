import Levine.RankThreeLowCharts.Chart637SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart637SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0637

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 637 0 = 88637 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 637 = 88823 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 88637 ≤ a) (hi : a < 88823) :
    CheckedAddress a := by
  by_cases h6 : a < 88733
  · by_cases h3 : a < 88685
    · by_cases h1 : a < 88653
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 88669
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 88701
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 88717
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 88781
    · by_cases h7 : a < 88749
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 88765
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 88797
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 88813
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 637 id < 116067)
    (h : address 637 id < RankThreeLowData.upper 637) :
    CheckedAddress (address 637 id) := by
  have eq : address 637 id = address 637 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked637Local : Checked (Archive.basis 3 637) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row637.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 637 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal637
    (row637.sound (by decide) tags637 terminal637 replay637) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index637.hits (RankThreeLowData.stars 637) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index637.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 637 localChecks id ordered f high


#print axioms checked637Local

end Levine.RankThreeLowCharts.Chart637
