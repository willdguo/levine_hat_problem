import Levine.RankThreeLowCharts.Chart476SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart476SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart476SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0476

namespace Levine.RankThreeLowCharts.Chart476
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 476 0 = 76524 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 476 = 76707 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 76524 ≤ a) (hi : a < 76707) :
    CheckedAddress a := by
  by_cases h6 : a < 76620
  · by_cases h3 : a < 76572
    · by_cases h1 : a < 76540
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 76556
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h4 : a < 76588
      · exact moves3 _ (by omega) (by omega)
      · by_cases h5 : a < 76604
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
  · by_cases h9 : a < 76668
    · by_cases h7 : a < 76636
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 76652
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
    · by_cases h10 : a < 76684
      · exact moves9 _ (by omega) (by omega)
      · by_cases h11 : a < 76700
        · exact moves10 _ (by omega) (by omega)
        · exact moves11 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 476 id < 116067)
    (h : address 476 id < RankThreeLowData.upper 476) :
    CheckedAddress (address 476 id) := by
  have eq : address 476 id = address 476 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked476Local : Checked (Archive.basis 3 476) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row476.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 476 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal476
    (row476.sound (by decide) tags476 terminal476 replay476) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index476.hits (RankThreeLowData.stars 476) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index476.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 476 localChecks id ordered f high


#print axioms checked476Local

end Levine.RankThreeLowCharts.Chart476
