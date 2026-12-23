import Levine.RankThreeLowCharts.Chart406SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart406SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0406

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 406 0 = 67294 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 406 = 67447 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 67294 ≤ a) (hi : a < 67447) :
    CheckedAddress a := by
  by_cases h5 : a < 67374
  · by_cases h2 : a < 67326
    · by_cases h1 : a < 67310
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 67342
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 67358
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 67406
    · by_cases h6 : a < 67390
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 67422
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 67438
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 406 id < 116067)
    (h : address 406 id < RankThreeLowData.upper 406) :
    CheckedAddress (address 406 id) := by
  have eq : address 406 id = address 406 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked406Local : Checked (Archive.basis 3 406) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row406.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 406 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal406
    (row406.sound (by decide) tags406 terminal406 replay406) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index406.hits (RankThreeLowData.stars 406) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index406.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 406 localChecks id ordered f high


#print axioms checked406Local

end Levine.RankThreeLowCharts.Chart406
