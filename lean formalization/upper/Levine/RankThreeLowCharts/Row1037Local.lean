import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves029
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves030
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves031
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves032
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves033
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves034
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves035
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves036
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves037
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves038
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves039
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves040
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves041
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves042
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves043
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves044
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves045
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves046
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves047
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves048
import Levine.RankThreeLowCharts.Chart1037SharedShards.Moves049
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1037

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1037 0 = 106607 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1037 = 107003 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 106607 ≤ a) (hi : a < 107003) :
    CheckedAddress a := by
  by_cases h25 : a < 106807
  · by_cases h12 : a < 106703
    · by_cases h6 : a < 106655
      · by_cases h3 : a < 106631
        · by_cases h1 : a < 106615
          · exact moves0 _ (by omega) (by omega)
          · by_cases h2 : a < 106623
            · exact moves1 _ (by omega) (by omega)
            · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 106639
          · exact moves3 _ (by omega) (by omega)
          · by_cases h5 : a < 106647
            · exact moves4 _ (by omega) (by omega)
            · exact moves5 _ (by omega) (by omega)
      · by_cases h9 : a < 106679
        · by_cases h7 : a < 106663
          · exact moves6 _ (by omega) (by omega)
          · by_cases h8 : a < 106671
            · exact moves7 _ (by omega) (by omega)
            · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 106687
          · exact moves9 _ (by omega) (by omega)
          · by_cases h11 : a < 106695
            · exact moves10 _ (by omega) (by omega)
            · exact moves11 _ (by omega) (by omega)
    · by_cases h18 : a < 106751
      · by_cases h15 : a < 106727
        · by_cases h13 : a < 106711
          · exact moves12 _ (by omega) (by omega)
          · by_cases h14 : a < 106719
            · exact moves13 _ (by omega) (by omega)
            · exact moves14 _ (by omega) (by omega)
        · by_cases h16 : a < 106735
          · exact moves15 _ (by omega) (by omega)
          · by_cases h17 : a < 106743
            · exact moves16 _ (by omega) (by omega)
            · exact moves17 _ (by omega) (by omega)
      · by_cases h21 : a < 106775
        · by_cases h19 : a < 106759
          · exact moves18 _ (by omega) (by omega)
          · by_cases h20 : a < 106767
            · exact moves19 _ (by omega) (by omega)
            · exact moves20 _ (by omega) (by omega)
        · by_cases h23 : a < 106791
          · by_cases h22 : a < 106783
            · exact moves21 _ (by omega) (by omega)
            · exact moves22 _ (by omega) (by omega)
          · by_cases h24 : a < 106799
            · exact moves23 _ (by omega) (by omega)
            · exact moves24 _ (by omega) (by omega)
  · by_cases h37 : a < 106903
    · by_cases h31 : a < 106855
      · by_cases h28 : a < 106831
        · by_cases h26 : a < 106815
          · exact moves25 _ (by omega) (by omega)
          · by_cases h27 : a < 106823
            · exact moves26 _ (by omega) (by omega)
            · exact moves27 _ (by omega) (by omega)
        · by_cases h29 : a < 106839
          · exact moves28 _ (by omega) (by omega)
          · by_cases h30 : a < 106847
            · exact moves29 _ (by omega) (by omega)
            · exact moves30 _ (by omega) (by omega)
      · by_cases h34 : a < 106879
        · by_cases h32 : a < 106863
          · exact moves31 _ (by omega) (by omega)
          · by_cases h33 : a < 106871
            · exact moves32 _ (by omega) (by omega)
            · exact moves33 _ (by omega) (by omega)
        · by_cases h35 : a < 106887
          · exact moves34 _ (by omega) (by omega)
          · by_cases h36 : a < 106895
            · exact moves35 _ (by omega) (by omega)
            · exact moves36 _ (by omega) (by omega)
    · by_cases h43 : a < 106951
      · by_cases h40 : a < 106927
        · by_cases h38 : a < 106911
          · exact moves37 _ (by omega) (by omega)
          · by_cases h39 : a < 106919
            · exact moves38 _ (by omega) (by omega)
            · exact moves39 _ (by omega) (by omega)
        · by_cases h41 : a < 106935
          · exact moves40 _ (by omega) (by omega)
          · by_cases h42 : a < 106943
            · exact moves41 _ (by omega) (by omega)
            · exact moves42 _ (by omega) (by omega)
      · by_cases h46 : a < 106975
        · by_cases h44 : a < 106959
          · exact moves43 _ (by omega) (by omega)
          · by_cases h45 : a < 106967
            · exact moves44 _ (by omega) (by omega)
            · exact moves45 _ (by omega) (by omega)
        · by_cases h48 : a < 106991
          · by_cases h47 : a < 106983
            · exact moves46 _ (by omega) (by omega)
            · exact moves47 _ (by omega) (by omega)
          · by_cases h49 : a < 106999
            · exact moves48 _ (by omega) (by omega)
            · exact moves49 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1037 id < 116067)
    (h : address 1037 id < RankThreeLowData.upper 1037) :
    CheckedAddress (address 1037 id) := by
  have eq : address 1037 id = address 1037 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1037Local : Checked (Archive.basis 3 1037) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1037.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1037 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1037
    (row1037.sound (by decide) tags1037 terminal1037 replay1037) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1037.hits (RankThreeLowData.stars 1037) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1037.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1037 localChecks id ordered f high


#print axioms checked1037Local

end Levine.RankThreeLowCharts.Chart1037
