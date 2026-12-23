import Levine.RankThreeLowCharts.Chart904SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart904SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart904SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart904SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart904SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart904SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0904

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 904 0 = 101288 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 904 = 101334 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 101288 ≤ a) (hi : a < 101334) :
    CheckedAddress a := by
  by_cases h3 : a < 101312
  · by_cases h1 : a < 101296
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 101304
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 101320
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 101328
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 904 id < 116067)
    (h : address 904 id < RankThreeLowData.upper 904) :
    CheckedAddress (address 904 id) := by
  have eq : address 904 id = address 904 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked904Local : Checked (Archive.basis 3 904) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row904.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 904 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal904
    (row904.sound (by decide) tags904 terminal904 replay904) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index904.hits (RankThreeLowData.stars 904) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index904.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 904 localChecks id ordered f high


#print axioms checked904Local

end Levine.RankThreeLowCharts.Chart904
