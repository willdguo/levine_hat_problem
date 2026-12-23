import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1323SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1323

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1323 0 = 113386 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1323 = 113465 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 113386 ≤ a) (hi : a < 113465) :
    CheckedAddress a := by
  by_cases h5 : a < 113426
  · by_cases h2 : a < 113402
    · by_cases h1 : a < 113394
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 113410
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 113418
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 113442
    · by_cases h6 : a < 113434
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 113450
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 113458
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1323 id < 116067)
    (h : address 1323 id < RankThreeLowData.upper 1323) :
    CheckedAddress (address 1323 id) := by
  have eq : address 1323 id = address 1323 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1323Local : Checked (Archive.basis 3 1323) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1323.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1323 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1323
    (row1323.sound (by decide) tags1323 terminal1323 replay1323) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1323.hits (RankThreeLowData.stars 1323) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1323.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1323 localChecks id ordered f high


#print axioms checked1323Local

end Levine.RankThreeLowCharts.Chart1323
