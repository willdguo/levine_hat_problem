import Levine.RankThreeLowCharts.Chart509SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart509SharedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0509

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 509 0 = 80216 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 509 = 80418 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 80216 ≤ a) (hi : a < 80418) :
    CheckedAddress a := by
  by_cases h6 : a < 80312
  · by_cases h3 : a < 80264
    · by_cases h1 : a < 80232
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 80248
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 80280
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 80296
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 80360
    · by_cases h7 : a < 80328
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 80344
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h11 : a < 80392
      · by_cases h10 : a < 80376
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 80408
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 509 id < 116067)
    (h : address 509 id < RankThreeLowData.upper 509) :
    CheckedAddress (address 509 id) := by
  have eq : address 509 id = address 509 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked509Local : Checked (Archive.basis 3 509) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row509.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 509 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal509
    (row509.sound (by decide) tags509 terminal509 replay509) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index509.hits (RankThreeLowData.stars 509) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index509.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 509 localChecks id ordered f high


#print axioms checked509Local

end Levine.RankThreeLowCharts.Chart509
