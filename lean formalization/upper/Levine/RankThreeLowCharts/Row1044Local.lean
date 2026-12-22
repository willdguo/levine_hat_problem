import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves029
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves030
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves031
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves032
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves033
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves034
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves035
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves036
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves037
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves038
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves039
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves040
import Levine.RankThreeLowCharts.Chart1044SharedShards.Moves041
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1044

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1044 0 = 107251 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1044 = 107587 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 107251 ≤ a) (hi : a < 107587) :
    CheckedAddress a := by
  by_cases h21 : a < 107419
  · by_cases h10 : a < 107331
    · by_cases h5 : a < 107291
      · by_cases h2 : a < 107267
        · by_cases h1 : a < 107259
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 107275
          · exact moves2 _ (by omega) (by omega)
          · by_cases h4 : a < 107283
            · exact moves3 _ (by omega) (by omega)
            · exact moves4 _ (by omega) (by omega)
      · by_cases h7 : a < 107307
        · by_cases h6 : a < 107299
          · exact moves5 _ (by omega) (by omega)
          · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 107315
          · exact moves7 _ (by omega) (by omega)
          · by_cases h9 : a < 107323
            · exact moves8 _ (by omega) (by omega)
            · exact moves9 _ (by omega) (by omega)
    · by_cases h15 : a < 107371
      · by_cases h12 : a < 107347
        · by_cases h11 : a < 107339
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 107355
          · exact moves12 _ (by omega) (by omega)
          · by_cases h14 : a < 107363
            · exact moves13 _ (by omega) (by omega)
            · exact moves14 _ (by omega) (by omega)
      · by_cases h18 : a < 107395
        · by_cases h16 : a < 107379
          · exact moves15 _ (by omega) (by omega)
          · by_cases h17 : a < 107387
            · exact moves16 _ (by omega) (by omega)
            · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 107403
          · exact moves18 _ (by omega) (by omega)
          · by_cases h20 : a < 107411
            · exact moves19 _ (by omega) (by omega)
            · exact moves20 _ (by omega) (by omega)
  · by_cases h31 : a < 107499
    · by_cases h26 : a < 107459
      · by_cases h23 : a < 107435
        · by_cases h22 : a < 107427
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 107443
          · exact moves23 _ (by omega) (by omega)
          · by_cases h25 : a < 107451
            · exact moves24 _ (by omega) (by omega)
            · exact moves25 _ (by omega) (by omega)
      · by_cases h28 : a < 107475
        · by_cases h27 : a < 107467
          · exact moves26 _ (by omega) (by omega)
          · exact moves27 _ (by omega) (by omega)
        · by_cases h29 : a < 107483
          · exact moves28 _ (by omega) (by omega)
          · by_cases h30 : a < 107491
            · exact moves29 _ (by omega) (by omega)
            · exact moves30 _ (by omega) (by omega)
    · by_cases h36 : a < 107539
      · by_cases h33 : a < 107515
        · by_cases h32 : a < 107507
          · exact moves31 _ (by omega) (by omega)
          · exact moves32 _ (by omega) (by omega)
        · by_cases h34 : a < 107523
          · exact moves33 _ (by omega) (by omega)
          · by_cases h35 : a < 107531
            · exact moves34 _ (by omega) (by omega)
            · exact moves35 _ (by omega) (by omega)
      · by_cases h39 : a < 107563
        · by_cases h37 : a < 107547
          · exact moves36 _ (by omega) (by omega)
          · by_cases h38 : a < 107555
            · exact moves37 _ (by omega) (by omega)
            · exact moves38 _ (by omega) (by omega)
        · by_cases h40 : a < 107571
          · exact moves39 _ (by omega) (by omega)
          · by_cases h41 : a < 107579
            · exact moves40 _ (by omega) (by omega)
            · exact moves41 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1044 id < 116067)
    (h : address 1044 id < RankThreeLowData.upper 1044) :
    CheckedAddress (address 1044 id) := by
  have eq : address 1044 id = address 1044 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1044Local : Checked (Archive.basis 3 1044) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1044.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1044 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1044
    (row1044.sound (by decide) tags1044 terminal1044 replay1044) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1044.hits (RankThreeLowData.stars 1044) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1044.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1044 localChecks id ordered f high


#print axioms checked1044Local

end Levine.RankThreeLowCharts.Chart1044
