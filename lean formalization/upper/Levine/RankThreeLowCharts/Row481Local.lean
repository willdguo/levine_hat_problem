import Levine.RankThreeLowCharts.Chart481SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart481SharedShards.Moves013
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0481

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 481 0 = 77185 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 481 = 77291 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 77185 ≤ a) (hi : a < 77291) :
    CheckedAddress a := by
  by_cases h7 : a < 77241
  · by_cases h3 : a < 77209
    · by_cases h1 : a < 77193
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 77201
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 77225
      · by_cases h4 : a < 77217
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 77233
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h10 : a < 77265
    · by_cases h8 : a < 77249
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 77257
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)
    · by_cases h12 : a < 77281
      · by_cases h11 : a < 77273
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)
      · by_cases h13 : a < 77289
        · exact moves12 _ (by omega) (by omega)
        · exact moves13 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 481 id < 116067)
    (h : address 481 id < RankThreeLowData.upper 481) :
    CheckedAddress (address 481 id) := by
  have eq : address 481 id = address 481 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked481Local : Checked (Archive.basis 3 481) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row481.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 481 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal481
    (row481.sound (by decide) tags481 terminal481 replay481) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index481.hits (RankThreeLowData.stars 481) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index481.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 481 localChecks id ordered f high


#print axioms checked481Local

end Levine.RankThreeLowCharts.Chart481
