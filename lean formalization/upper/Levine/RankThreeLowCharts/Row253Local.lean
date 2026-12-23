import Levine.RankThreeLowCharts.Chart253SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart253SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart253SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart253SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0253

namespace Levine.RankThreeLowCharts.Chart253
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 253 0 = 50838 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 253 = 51076 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 50838 ≤ a) (hi : a < 51076) :
    CheckedAddress a := by
  by_cases h7 : a < 50950
  · by_cases h3 : a < 50886
    · by_cases h1 : a < 50854
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 50870
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 50918
      · by_cases h4 : a < 50902
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 50934
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h11 : a < 51014
    · by_cases h9 : a < 50982
      · by_cases h8 : a < 50966
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 50998
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
    · by_cases h13 : a < 51046
      · by_cases h12 : a < 51030
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 51062
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 253 id < 116067)
    (h : address 253 id < RankThreeLowData.upper 253) :
    CheckedAddress (address 253 id) := by
  have eq : address 253 id = address 253 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked253Local : Checked (Archive.basis 3 253) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row253.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 253 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal253
    (row253.sound (by decide) tags253 terminal253 replay253) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index253.hits (RankThreeLowData.stars 253) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index253.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 253 localChecks id ordered f high


#print axioms checked253Local

end Levine.RankThreeLowCharts.Chart253
