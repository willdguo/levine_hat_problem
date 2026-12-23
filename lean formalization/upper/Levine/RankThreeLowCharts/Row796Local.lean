import Levine.RankThreeLowCharts.Chart796SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart796SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart796SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart796SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart796SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart796SharedShards.Moves005
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0796

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 796 0 = 97326 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 796 = 97410 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 97326 ≤ a) (hi : a < 97410) :
    CheckedAddress a := by
  by_cases h3 : a < 97374
  · by_cases h1 : a < 97342
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 97358
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h4 : a < 97390
    · exact moves3 _ (by omega) (by omega)
    · by_cases h5 : a < 97406
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 796 id < 116067)
    (h : address 796 id < RankThreeLowData.upper 796) :
    CheckedAddress (address 796 id) := by
  have eq : address 796 id = address 796 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked796Local : Checked (Archive.basis 3 796) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row796.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 796 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal796
    (row796.sound (by decide) tags796 terminal796 replay796) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index796.hits (RankThreeLowData.stars 796) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index796.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 796 localChecks id ordered f high


#print axioms checked796Local

end Levine.RankThreeLowCharts.Chart796
