import Levine.RankThreeLowCharts.Chart664SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart664SharedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0664

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 664 0 = 89671 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 664 = 89759 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 89671 ≤ a) (hi : a < 89759) :
    CheckedAddress a := by
  by_cases h5 : a < 89711
  · by_cases h2 : a < 89687
    · by_cases h1 : a < 89679
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 89695
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 89703
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h8 : a < 89735
    · by_cases h6 : a < 89719
      · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 89727
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
    · by_cases h9 : a < 89743
      · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 89751
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 664 id < 116067)
    (h : address 664 id < RankThreeLowData.upper 664) :
    CheckedAddress (address 664 id) := by
  have eq : address 664 id = address 664 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked664Local : Checked (Archive.basis 3 664) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row664.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 664 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal664
    (row664.sound (by decide) tags664 terminal664 replay664) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index664.hits (RankThreeLowData.stars 664) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index664.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 664 localChecks id ordered f high


#print axioms checked664Local

end Levine.RankThreeLowCharts.Chart664
