import Levine.RankThreeLowCharts.Chart657SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart657SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0657

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 657 0 = 89593 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 657 = 89671 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 89593 ≤ a) (hi : a < 89671) :
    CheckedAddress a := by
  by_cases h5 : a < 89633
  · by_cases h2 : a < 89609
    · by_cases h1 : a < 89601
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 89617
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 89625
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 89649
    · by_cases h6 : a < 89641
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 89657
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 89665
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 657 id < 116067)
    (h : address 657 id < RankThreeLowData.upper 657) :
    CheckedAddress (address 657 id) := by
  have eq : address 657 id = address 657 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked657Local : Checked (Archive.basis 3 657) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row657.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 657 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal657
    (row657.sound (by decide) tags657 terminal657 replay657) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index657.hits (RankThreeLowData.stars 657) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index657.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 657 localChecks id ordered f high


#print axioms checked657Local

end Levine.RankThreeLowCharts.Chart657
