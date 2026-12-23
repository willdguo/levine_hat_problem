import Levine.RankThreeLowCharts.Chart219SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves029
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves030
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves031
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves032
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves033
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves034
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves035
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves036
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves037
import Levine.RankThreeLowCharts.Chart219SharedShards.Moves038
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0219

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 219 0 = 45393 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 219 = 45705 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 45393 ≤ a) (hi : a < 45705) :
    CheckedAddress a := by
  by_cases h19 : a < 45545
  · by_cases h9 : a < 45465
    · by_cases h4 : a < 45425
      · by_cases h2 : a < 45409
        · by_cases h1 : a < 45401
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 45417
          · exact moves2 _ (by omega) (by omega)
          · exact moves3 _ (by omega) (by omega)
      · by_cases h6 : a < 45441
        · by_cases h5 : a < 45433
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 45449
          · exact moves6 _ (by omega) (by omega)
          · by_cases h8 : a < 45457
            · exact moves7 _ (by omega) (by omega)
            · exact moves8 _ (by omega) (by omega)
    · by_cases h14 : a < 45505
      · by_cases h11 : a < 45481
        · by_cases h10 : a < 45473
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
        · by_cases h12 : a < 45489
          · exact moves11 _ (by omega) (by omega)
          · by_cases h13 : a < 45497
            · exact moves12 _ (by omega) (by omega)
            · exact moves13 _ (by omega) (by omega)
      · by_cases h16 : a < 45521
        · by_cases h15 : a < 45513
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 45529
          · exact moves16 _ (by omega) (by omega)
          · by_cases h18 : a < 45537
            · exact moves17 _ (by omega) (by omega)
            · exact moves18 _ (by omega) (by omega)
  · by_cases h29 : a < 45625
    · by_cases h24 : a < 45585
      · by_cases h21 : a < 45561
        · by_cases h20 : a < 45553
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)
        · by_cases h22 : a < 45569
          · exact moves21 _ (by omega) (by omega)
          · by_cases h23 : a < 45577
            · exact moves22 _ (by omega) (by omega)
            · exact moves23 _ (by omega) (by omega)
      · by_cases h26 : a < 45601
        · by_cases h25 : a < 45593
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)
        · by_cases h27 : a < 45609
          · exact moves26 _ (by omega) (by omega)
          · by_cases h28 : a < 45617
            · exact moves27 _ (by omega) (by omega)
            · exact moves28 _ (by omega) (by omega)
    · by_cases h34 : a < 45665
      · by_cases h31 : a < 45641
        · by_cases h30 : a < 45633
          · exact moves29 _ (by omega) (by omega)
          · exact moves30 _ (by omega) (by omega)
        · by_cases h32 : a < 45649
          · exact moves31 _ (by omega) (by omega)
          · by_cases h33 : a < 45657
            · exact moves32 _ (by omega) (by omega)
            · exact moves33 _ (by omega) (by omega)
      · by_cases h36 : a < 45681
        · by_cases h35 : a < 45673
          · exact moves34 _ (by omega) (by omega)
          · exact moves35 _ (by omega) (by omega)
        · by_cases h37 : a < 45689
          · exact moves36 _ (by omega) (by omega)
          · by_cases h38 : a < 45697
            · exact moves37 _ (by omega) (by omega)
            · exact moves38 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 219 id < 116067)
    (h : address 219 id < RankThreeLowData.upper 219) :
    CheckedAddress (address 219 id) := by
  have eq : address 219 id = address 219 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked219Local : Checked (Archive.basis 3 219) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row219.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 219 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal219
    (row219.sound (by decide) tags219 terminal219 replay219) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index219.hits (RankThreeLowData.stars 219) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index219.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 219 localChecks id ordered f high


#print axioms checked219Local

end Levine.RankThreeLowCharts.Chart219
