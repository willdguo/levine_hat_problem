import Levine.RankThreeLowCharts.Chart67SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart67SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0067

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 67 0 = 27345 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 67 = 27451 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 27345 ≤ a) (hi : a < 27451) :
    CheckedAddress a := by
  by_cases h3 : a < 27393
  · by_cases h1 : a < 27361
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 27377
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 27425
    · by_cases h4 : a < 27409
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 27441
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 67 id < 116067)
    (h : address 67 id < RankThreeLowData.upper 67) :
    CheckedAddress (address 67 id) := by
  have eq : address 67 id = address 67 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked67Local : Checked (Archive.basis 3 67) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row67.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 67 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal67
    (row67.sound (by decide) tags67 terminal67 replay67) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index67.hits (RankThreeLowData.stars 67) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index67.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 67 localChecks id ordered f high


#print axioms checked67Local

end Levine.RankThreeLowCharts.Chart67
