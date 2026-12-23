import Levine.RankThreeLowCharts.Chart364SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart364SharedShards.Moves015
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0364

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 364 0 = 62525 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 364 = 62773 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 62525 ≤ a) (hi : a < 62773) :
    CheckedAddress a := by
  by_cases h8 : a < 62653
  · by_cases h4 : a < 62589
    · by_cases h2 : a < 62557
      · by_cases h1 : a < 62541
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 62573
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 62621
      · by_cases h5 : a < 62605
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 62637
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
  · by_cases h12 : a < 62717
    · by_cases h10 : a < 62685
      · by_cases h9 : a < 62669
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 62701
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
    · by_cases h14 : a < 62749
      · by_cases h13 : a < 62733
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 62765
        · exact moves14 _ (by omega) (by omega)
        · exact moves15 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 364 id < 116067)
    (h : address 364 id < RankThreeLowData.upper 364) :
    CheckedAddress (address 364 id) := by
  have eq : address 364 id = address 364 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked364Local : Checked (Archive.basis 3 364) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row364.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 364 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal364
    (row364.sound (by decide) tags364 terminal364 replay364) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index364.hits (RankThreeLowData.stars 364) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index364.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 364 localChecks id ordered f high


#print axioms checked364Local

end Levine.RankThreeLowCharts.Chart364
