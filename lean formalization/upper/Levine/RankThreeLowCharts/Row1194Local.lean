import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1194SharedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1194

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1194 0 = 110460 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1194 = 110556 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 110460 ≤ a) (hi : a < 110556) :
    CheckedAddress a := by
  by_cases h6 : a < 110508
  · by_cases h3 : a < 110484
    · by_cases h1 : a < 110468
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 110476
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 110492
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 110500
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 110532
    · by_cases h7 : a < 110516
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 110524
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 110540
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 110548
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1194 id < 116067)
    (h : address 1194 id < RankThreeLowData.upper 1194) :
    CheckedAddress (address 1194 id) := by
  have eq : address 1194 id = address 1194 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1194Local : Checked (Archive.basis 3 1194) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1194.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1194 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1194
    (row1194.sound (by decide) tags1194 terminal1194 replay1194) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1194.hits (RankThreeLowData.stars 1194) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1194.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1194 localChecks id ordered f high


#print axioms checked1194Local

end Levine.RankThreeLowCharts.Chart1194
