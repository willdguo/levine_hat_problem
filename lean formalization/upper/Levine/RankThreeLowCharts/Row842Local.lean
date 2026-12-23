import Levine.RankThreeLowCharts.Chart842SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart842SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0842

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 842 0 = 98917 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 842 = 98995 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 98917 ≤ a) (hi : a < 98995) :
    CheckedAddress a := by
  by_cases h5 : a < 98957
  · by_cases h2 : a < 98933
    · by_cases h1 : a < 98925
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 98941
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 98949
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 98973
    · by_cases h6 : a < 98965
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 98981
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 98989
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 842 id < 116067)
    (h : address 842 id < RankThreeLowData.upper 842) :
    CheckedAddress (address 842 id) := by
  have eq : address 842 id = address 842 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked842Local : Checked (Archive.basis 3 842) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row842.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 842 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal842
    (row842.sound (by decide) tags842 terminal842 replay842) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index842.hits (RankThreeLowData.stars 842) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index842.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 842 localChecks id ordered f high


#print axioms checked842Local

end Levine.RankThreeLowCharts.Chart842
