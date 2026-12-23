import Levine.RankThreeLowCharts.Chart484SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart484SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0484

namespace Levine.RankThreeLowCharts.Chart484
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 484 0 = 77631 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 484 = 77709 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 77631 ≤ a) (hi : a < 77709) :
    CheckedAddress a := by
  by_cases h5 : a < 77671
  · by_cases h2 : a < 77647
    · by_cases h1 : a < 77639
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 77655
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 77663
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 77687
    · by_cases h6 : a < 77679
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 77695
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 77703
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 484 id < 116067)
    (h : address 484 id < RankThreeLowData.upper 484) :
    CheckedAddress (address 484 id) := by
  have eq : address 484 id = address 484 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked484Local : Checked (Archive.basis 3 484) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row484.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 484 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal484
    (row484.sound (by decide) tags484 terminal484 replay484) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index484.hits (RankThreeLowData.stars 484) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index484.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 484 localChecks id ordered f high


#print axioms checked484Local

end Levine.RankThreeLowCharts.Chart484
