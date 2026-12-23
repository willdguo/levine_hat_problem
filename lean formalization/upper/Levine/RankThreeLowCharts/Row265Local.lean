import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup007
import Levine.RankThreeLowCharts.Chart265SharedShards.MovesGroup008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0265

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 265 0 = 55197 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 265 = 55719 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 55197 ≤ a) (hi : a < 55719) :
    CheckedAddress a := by
  by_cases h16 : a < 55453
  · by_cases h8 : a < 55325
    · by_cases h4 : a < 55261
      · by_cases h2 : a < 55229
        · by_cases h1 : a < 55213
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 55245
          · exact moves2 _ (by omega) (by omega)
          · exact moves3 _ (by omega) (by omega)
      · by_cases h6 : a < 55293
        · by_cases h5 : a < 55277
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 55309
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
    · by_cases h12 : a < 55389
      · by_cases h10 : a < 55357
        · by_cases h9 : a < 55341
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 55373
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
      · by_cases h14 : a < 55421
        · by_cases h13 : a < 55405
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 55437
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
  · by_cases h24 : a < 55581
    · by_cases h20 : a < 55517
      · by_cases h18 : a < 55485
        · by_cases h17 : a < 55469
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 55501
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
      · by_cases h22 : a < 55549
        · by_cases h21 : a < 55533
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)
        · by_cases h23 : a < 55565
          · exact moves22 _ (by omega) (by omega)
          · exact moves23 _ (by omega) (by omega)
    · by_cases h28 : a < 55645
      · by_cases h26 : a < 55613
        · by_cases h25 : a < 55597
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)
        · by_cases h27 : a < 55629
          · exact moves26 _ (by omega) (by omega)
          · exact moves27 _ (by omega) (by omega)
      · by_cases h30 : a < 55677
        · by_cases h29 : a < 55661
          · exact moves28 _ (by omega) (by omega)
          · exact moves29 _ (by omega) (by omega)
        · by_cases h31 : a < 55693
          · exact moves30 _ (by omega) (by omega)
          · by_cases h32 : a < 55709
            · exact moves31 _ (by omega) (by omega)
            · exact moves32 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 265 id < 116067)
    (h : address 265 id < RankThreeLowData.upper 265) :
    CheckedAddress (address 265 id) := by
  have eq : address 265 id = address 265 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked265Local : Checked (Archive.basis 3 265) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row265.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 265 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal265
    (row265.sound (by decide) tags265 terminal265 replay265) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index265.hits (RankThreeLowData.stars 265) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index265.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 265 localChecks id ordered f high


#print axioms checked265Local

end Levine.RankThreeLowCharts.Chart265
