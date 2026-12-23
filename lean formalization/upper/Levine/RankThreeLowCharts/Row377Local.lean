import Levine.RankThreeLowCharts.Chart377SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart377SharedShards.Moves006
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0377

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 377 0 = 66174 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 377 = 66278 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 66174 ≤ a) (hi : a < 66278) :
    CheckedAddress a := by
  by_cases h3 : a < 66222
  · by_cases h1 : a < 66190
    · exact moves0 _ (by omega) (by omega)
    · by_cases h2 : a < 66206
      · exact moves1 _ (by omega) (by omega)
      · exact moves2 _ (by omega) (by omega)
  · by_cases h5 : a < 66254
    · by_cases h4 : a < 66238
      · exact moves3 _ (by omega) (by omega)
      · exact moves4 _ (by omega) (by omega)
    · by_cases h6 : a < 66270
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 377 id < 116067)
    (h : address 377 id < RankThreeLowData.upper 377) :
    CheckedAddress (address 377 id) := by
  have eq : address 377 id = address 377 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked377Local : Checked (Archive.basis 3 377) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row377.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 377 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal377
    (row377.sound (by decide) tags377 terminal377 replay377) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index377.hits (RankThreeLowData.stars 377) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index377.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 377 localChecks id ordered f high


#print axioms checked377Local

end Levine.RankThreeLowCharts.Chart377
