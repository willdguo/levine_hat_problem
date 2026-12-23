import Levine.RankThreeLowCharts.Chart576SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart576SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0576

namespace Levine.RankThreeLowCharts.Chart576
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 576 0 = 85603 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 576 = 85781 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 85603 ≤ a) (hi : a < 85781) :
    CheckedAddress a := by
  by_cases h6 : a < 85699
  · by_cases h3 : a < 85651
    · by_cases h1 : a < 85619
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 85635
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 85667
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 85683
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 85747
    · by_cases h7 : a < 85715
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 85731
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 85763
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 85779
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 576 id < 116067)
    (h : address 576 id < RankThreeLowData.upper 576) :
    CheckedAddress (address 576 id) := by
  have eq : address 576 id = address 576 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked576Local : Checked (Archive.basis 3 576) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row576.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 576 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal576
    (row576.sound (by decide) tags576 terminal576 replay576) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index576.hits (RankThreeLowData.stars 576) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index576.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 576 localChecks id ordered f high


#print axioms checked576Local

end Levine.RankThreeLowCharts.Chart576
