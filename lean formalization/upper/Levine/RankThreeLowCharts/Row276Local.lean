import Levine.RankThreeLowCharts.Chart276SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart276SharedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0276

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 276 0 = 56539 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 276 = 56715 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 56539 ≤ a) (hi : a < 56715) :
    CheckedAddress a := by
  by_cases h5 : a < 56619
  · by_cases h2 : a < 56571
    · by_cases h1 : a < 56555
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 56587
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 56603
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h8 : a < 56667
    · by_cases h6 : a < 56635
      · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 56651
        · exact moves6 _ (by omega) (by omega)
        · exact moves7 _ (by omega) (by omega)
    · by_cases h9 : a < 56683
      · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 56699
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 276 id < 116067)
    (h : address 276 id < RankThreeLowData.upper 276) :
    CheckedAddress (address 276 id) := by
  have eq : address 276 id = address 276 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked276Local : Checked (Archive.basis 3 276) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row276.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 276 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal276
    (row276.sound (by decide) tags276 terminal276 replay276) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index276.hits (RankThreeLowData.stars 276) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index276.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 276 localChecks id ordered f high


#print axioms checked276Local

end Levine.RankThreeLowCharts.Chart276
