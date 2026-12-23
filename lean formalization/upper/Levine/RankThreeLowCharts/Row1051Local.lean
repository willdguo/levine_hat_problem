import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup007
import Levine.RankThreeLowCharts.Chart1051SharedShards.MovesGroup008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1051

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1051 0 = 107807 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1051 = 108335 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 107807 ≤ a) (hi : a < 108335) :
    CheckedAddress a := by
  by_cases h16 : a < 108063
  · by_cases h8 : a < 107935
    · by_cases h4 : a < 107871
      · by_cases h2 : a < 107839
        · by_cases h1 : a < 107823
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 107855
          · exact moves2 _ (by omega) (by omega)
          · exact moves3 _ (by omega) (by omega)
      · by_cases h6 : a < 107903
        · by_cases h5 : a < 107887
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 107919
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
    · by_cases h12 : a < 107999
      · by_cases h10 : a < 107967
        · by_cases h9 : a < 107951
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 107983
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
      · by_cases h14 : a < 108031
        · by_cases h13 : a < 108015
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 108047
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
  · by_cases h24 : a < 108191
    · by_cases h20 : a < 108127
      · by_cases h18 : a < 108095
        · by_cases h17 : a < 108079
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 108111
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
      · by_cases h22 : a < 108159
        · by_cases h21 : a < 108143
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)
        · by_cases h23 : a < 108175
          · exact moves22 _ (by omega) (by omega)
          · exact moves23 _ (by omega) (by omega)
    · by_cases h28 : a < 108255
      · by_cases h26 : a < 108223
        · by_cases h25 : a < 108207
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)
        · by_cases h27 : a < 108239
          · exact moves26 _ (by omega) (by omega)
          · exact moves27 _ (by omega) (by omega)
      · by_cases h30 : a < 108287
        · by_cases h29 : a < 108271
          · exact moves28 _ (by omega) (by omega)
          · exact moves29 _ (by omega) (by omega)
        · by_cases h31 : a < 108303
          · exact moves30 _ (by omega) (by omega)
          · by_cases h32 : a < 108319
            · exact moves31 _ (by omega) (by omega)
            · exact moves32 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1051 id < 116067)
    (h : address 1051 id < RankThreeLowData.upper 1051) :
    CheckedAddress (address 1051 id) := by
  have eq : address 1051 id = address 1051 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1051Local : Checked (Archive.basis 3 1051) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1051.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1051 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1051
    (row1051.sound (by decide) tags1051 terminal1051 replay1051) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1051.hits (RankThreeLowData.stars 1051) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1051.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1051 localChecks id ordered f high


#print axioms checked1051Local

end Levine.RankThreeLowCharts.Chart1051
