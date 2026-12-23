import Levine.RankThreeLowCharts.Chart306SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart306SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0306

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 306 0 = 59698 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 306 = 59880 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 59698 ≤ a) (hi : a < 59880) :
    CheckedAddress a := by
  by_cases h6 : a < 59794
  · by_cases h3 : a < 59746
    · by_cases h1 : a < 59714
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 59730
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 59762
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 59778
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 59842
    · by_cases h7 : a < 59810
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 59826
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 59858
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 59874
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 306 id < 116067)
    (h : address 306 id < RankThreeLowData.upper 306) :
    CheckedAddress (address 306 id) := by
  have eq : address 306 id = address 306 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked306Local : Checked (Archive.basis 3 306) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row306.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 306 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal306
    (row306.sound (by decide) tags306 terminal306 replay306) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index306.hits (RankThreeLowData.stars 306) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index306.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 306 localChecks id ordered f high


#print axioms checked306Local

end Levine.RankThreeLowCharts.Chart306
