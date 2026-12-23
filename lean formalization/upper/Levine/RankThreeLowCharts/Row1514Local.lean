import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves029
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves030
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves031
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves032
import Levine.RankThreeLowCharts.Chart1514SharedShards.Moves033
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1514

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1514 0 = 115595 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1514 = 115863 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 115595 ≤ a) (hi : a < 115863) :
    CheckedAddress a := by
  by_cases h17 : a < 115731
  · by_cases h8 : a < 115659
    · by_cases h4 : a < 115627
      · by_cases h2 : a < 115611
        · by_cases h1 : a < 115603
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 115619
          · exact moves2 _ (by omega) (by omega)
          · exact moves3 _ (by omega) (by omega)
      · by_cases h6 : a < 115643
        · by_cases h5 : a < 115635
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 115651
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
    · by_cases h12 : a < 115691
      · by_cases h10 : a < 115675
        · by_cases h9 : a < 115667
          · exact moves8 _ (by omega) (by omega)
          · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 115683
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
      · by_cases h14 : a < 115707
        · by_cases h13 : a < 115699
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 115715
          · exact moves14 _ (by omega) (by omega)
          · by_cases h16 : a < 115723
            · exact moves15 _ (by omega) (by omega)
            · exact moves16 _ (by omega) (by omega)
  · by_cases h25 : a < 115795
    · by_cases h21 : a < 115763
      · by_cases h19 : a < 115747
        · by_cases h18 : a < 115739
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 115755
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)
      · by_cases h23 : a < 115779
        · by_cases h22 : a < 115771
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 115787
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)
    · by_cases h29 : a < 115827
      · by_cases h27 : a < 115811
        · by_cases h26 : a < 115803
          · exact moves25 _ (by omega) (by omega)
          · exact moves26 _ (by omega) (by omega)
        · by_cases h28 : a < 115819
          · exact moves27 _ (by omega) (by omega)
          · exact moves28 _ (by omega) (by omega)
      · by_cases h31 : a < 115843
        · by_cases h30 : a < 115835
          · exact moves29 _ (by omega) (by omega)
          · exact moves30 _ (by omega) (by omega)
        · by_cases h32 : a < 115851
          · exact moves31 _ (by omega) (by omega)
          · by_cases h33 : a < 115859
            · exact moves32 _ (by omega) (by omega)
            · exact moves33 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1514 id < 116067)
    (h : address 1514 id < RankThreeLowData.upper 1514) :
    CheckedAddress (address 1514 id) := by
  have eq : address 1514 id = address 1514 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1514Local : Checked (Archive.basis 3 1514) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1514.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1514 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1514
    (row1514.sound (by decide) tags1514 terminal1514 replay1514) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1514.hits (RankThreeLowData.stars 1514) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1514.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1514 localChecks id ordered f high


#print axioms checked1514Local

end Levine.RankThreeLowCharts.Chart1514
