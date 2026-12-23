import Levine.RankThreeLowCharts.Chart1272SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart1272SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart1272SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1272

namespace Levine.RankThreeLowCharts.Chart1272
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1272 0 = 111761 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1272 = 111904 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 111761 ≤ a) (hi : a < 111904) :
    CheckedAddress a := by
  by_cases h4 : a < 111825
  · by_cases h2 : a < 111793
    · by_cases h1 : a < 111777
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 111809
      · exact moves2 _ (by omega) (by omega)
      · exact moves3 _ (by omega) (by omega)
  · by_cases h6 : a < 111857
    · by_cases h5 : a < 111841
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)
    · by_cases h7 : a < 111873
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 111889
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1272 id < 116067)
    (h : address 1272 id < RankThreeLowData.upper 1272) :
    CheckedAddress (address 1272 id) := by
  have eq : address 1272 id = address 1272 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1272Local : Checked (Archive.basis 3 1272) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1272.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1272 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1272
    (row1272.sound (by decide) tags1272 terminal1272 replay1272) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1272.hits (RankThreeLowData.stars 1272) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1272.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1272 localChecks id ordered f high


#print axioms checked1272Local

end Levine.RankThreeLowCharts.Chart1272
