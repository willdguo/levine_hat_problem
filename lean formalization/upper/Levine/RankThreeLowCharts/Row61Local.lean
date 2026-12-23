import Levine.RankThreeLowCharts.Chart61SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart61SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0061

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 61 0 = 27193 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 61 = 27345 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 27193 ≤ a) (hi : a < 27345) :
    CheckedAddress a := by
  by_cases h5 : a < 27273
  · by_cases h2 : a < 27225
    · by_cases h1 : a < 27209
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 27241
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 27257
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 27305
    · by_cases h6 : a < 27289
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 27321
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 27337
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 61 id < 116067)
    (h : address 61 id < RankThreeLowData.upper 61) :
    CheckedAddress (address 61 id) := by
  have eq : address 61 id = address 61 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked61Local : Checked (Archive.basis 3 61) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row61.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 61 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal61
    (row61.sound (by decide) tags61 terminal61 replay61) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index61.hits (RankThreeLowData.stars 61) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index61.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 61 localChecks id ordered f high


#print axioms checked61Local

end Levine.RankThreeLowCharts.Chart61
