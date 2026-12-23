import Levine.RankThreeLowCharts.Chart80SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart80SharedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0080

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 80 0 = 29394 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 80 = 29496 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 29394 ≤ a) (hi : a < 29496) :
    CheckedAddress a := by
  by_cases h6 : a < 29442
  · by_cases h3 : a < 29418
    · by_cases h1 : a < 29402
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 29410
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 29426
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 29434
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 29466
    · by_cases h7 : a < 29450
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 29458
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h11 : a < 29482
      · by_cases h10 : a < 29474
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 29490
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 80 id < 116067)
    (h : address 80 id < RankThreeLowData.upper 80) :
    CheckedAddress (address 80 id) := by
  have eq : address 80 id = address 80 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked80Local : Checked (Archive.basis 3 80) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row80.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 80 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal80
    (row80.sound (by decide) tags80 terminal80 replay80) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index80.hits (RankThreeLowData.stars 80) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index80.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 80 localChecks id ordered f high


#print axioms checked80Local

end Levine.RankThreeLowCharts.Chart80
