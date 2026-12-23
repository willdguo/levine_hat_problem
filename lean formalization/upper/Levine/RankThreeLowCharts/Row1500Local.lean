import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1500SharedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1500

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1500 0 = 115497 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1500 = 115575 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 115497 ≤ a) (hi : a < 115575) :
    CheckedAddress a := by
  by_cases h5 : a < 115537
  · by_cases h2 : a < 115513
    · by_cases h1 : a < 115505
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 115521
      · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 115529
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
  · by_cases h7 : a < 115553
    · by_cases h6 : a < 115545
      · exact moves5 _ (by omega) (by omega)
      · exact moves6 _ (by omega) (by omega)
    · by_cases h8 : a < 115561
      · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 115569
        · exact moves8 _ (by omega) (by omega)
        · exact moves9 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1500 id < 116067)
    (h : address 1500 id < RankThreeLowData.upper 1500) :
    CheckedAddress (address 1500 id) := by
  have eq : address 1500 id = address 1500 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1500Local : Checked (Archive.basis 3 1500) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1500.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1500 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1500
    (row1500.sound (by decide) tags1500 terminal1500 replay1500) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1500.hits (RankThreeLowData.stars 1500) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1500.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1500 localChecks id ordered f high


#print axioms checked1500Local

end Levine.RankThreeLowCharts.Chart1500
