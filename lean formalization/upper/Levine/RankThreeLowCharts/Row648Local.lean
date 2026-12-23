import Levine.RankThreeLowCharts.Chart648SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart648SharedShards.Moves017
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0648

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 648 0 = 89128 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 648 = 89272 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 89128 ≤ a) (hi : a < 89272) :
    CheckedAddress a := by
  by_cases h9 : a < 89200
  · by_cases h4 : a < 89160
    · by_cases h2 : a < 89144
      · by_cases h1 : a < 89136
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 89152
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 89176
      · by_cases h5 : a < 89168
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 89184
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 89192
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h13 : a < 89232
    · by_cases h11 : a < 89216
      · by_cases h10 : a < 89208
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 89224
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
    · by_cases h15 : a < 89248
      · by_cases h14 : a < 89240
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 89256
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 89264
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 648 id < 116067)
    (h : address 648 id < RankThreeLowData.upper 648) :
    CheckedAddress (address 648 id) := by
  have eq : address 648 id = address 648 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked648Local : Checked (Archive.basis 3 648) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row648.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 648 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal648
    (row648.sound (by decide) tags648 terminal648 replay648) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index648.hits (RankThreeLowData.stars 648) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index648.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 648 localChecks id ordered f high


#print axioms checked648Local

end Levine.RankThreeLowCharts.Chart648
