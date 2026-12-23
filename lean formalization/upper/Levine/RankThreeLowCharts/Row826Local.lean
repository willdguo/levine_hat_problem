import Levine.RankThreeLowCharts.Chart826SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart826SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0826

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 826 0 = 98466 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 826 = 98562 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 98466 ≤ a) (hi : a < 98562) :
    CheckedAddress a := by
  by_cases h6 : a < 98514
  · by_cases h3 : a < 98490
    · by_cases h1 : a < 98474
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 98482
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 98498
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 98506
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 98538
    · by_cases h7 : a < 98522
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 98530
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 98546
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 98554
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 826 id < 116067)
    (h : address 826 id < RankThreeLowData.upper 826) :
    CheckedAddress (address 826 id) := by
  have eq : address 826 id = address 826 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked826Local : Checked (Archive.basis 3 826) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row826.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 826 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal826
    (row826.sound (by decide) tags826 terminal826 replay826) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index826.hits (RankThreeLowData.stars 826) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index826.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 826 localChecks id ordered f high


#print axioms checked826Local

end Levine.RankThreeLowCharts.Chart826
