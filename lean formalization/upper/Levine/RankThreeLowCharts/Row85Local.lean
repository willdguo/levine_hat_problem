import Levine.RankThreeLowCharts.Chart85SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart85SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0085

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 85 0 = 30847 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 85 = 30923 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 30847 ≤ a) (hi : a < 30923) :
    CheckedAddress a := by
  by_cases h5 : a < 30887
  · by_cases h2 : a < 30863
    · by_cases h1 : a < 30855
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 30871
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 30879
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 30903
    · by_cases h6 : a < 30895
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 30911
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 30919
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 85 id < 116067)
    (h : address 85 id < RankThreeLowData.upper 85) :
    CheckedAddress (address 85 id) := by
  have eq : address 85 id = address 85 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked85Local : Checked (Archive.basis 3 85) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row85.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 85 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal85
    (row85.sound (by decide) tags85 terminal85 replay85) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index85.hits (RankThreeLowData.stars 85) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index85.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 85 localChecks id ordered f high


#print axioms checked85Local

end Levine.RankThreeLowCharts.Chart85
